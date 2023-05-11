From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylyzer: init at 0.0.26
Date: Thu, 11 May 2023 01:13:32 +0000
Message-ID: <229114.rc1190536361@nixpkgs.nixlore.dev>
In-Reply-To: <229114.rc1190203203@nixpkgs.nixlore.dev>
References: <229114@nixpkgs.nixlore.dev> <229114.rc1190203203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229114#discussion_r1190536361
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/pylyzer/default.nix b/pkgs/development/tools/language-servers/pylyzer/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    git
> +    python3
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [ python3 ];

Thanks, I missed the build failure on darwin.
