From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nerd-dictation: init at unstable-2022-07-12
Date: Sat, 06 Aug 2022 14:32:07 +0000
Message-ID: <185148.rc939535328@nixpkgs.nixlore.dev>
In-Reply-To: <185148.rc939055816@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev> <185148.rc939055816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148#discussion_r939535328
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk-api/default.nix b/pkgs/tools/audio/vosk-api/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = [
> +    (kaldi.overrideAttrs (attrs: {

The only way to prevent that is to use shadowing. So I went there.
