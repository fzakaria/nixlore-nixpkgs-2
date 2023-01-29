From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nerd-dictation: init at unstable-2022-07-12
Date: Sun, 29 Jan 2023 22:38:32 +0000
Message-ID: <185148.rc1090066854@nixpkgs.nixlore.dev>
In-Reply-To: <185148.rc939055816@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev> <185148.rc939055816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148#discussion_r1090066854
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

Top-level overrides are now discouraged: https://github.com/NixOS/nixpkgs/issues/204303
