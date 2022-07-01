From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika: init at 0.0.12
Date: Fri, 01 Jul 2022 13:43:08 +0000
Message-ID: <179763.rc911976071@nixpkgs.nixlore.dev>
In-Reply-To: <179763.rc911884311@nixpkgs.nixlore.dev>
References: <179763@nixpkgs.nixlore.dev> <179763.rc911884311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179763#discussion_r911976071
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pika/default.nix b/pkgs/tools/misc/pika/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    mkdir -p "$out/Applications/Pika.app"
> +    cp -R . "$out/Applications/Pika.app"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://superhighfives.com/pika";
> +    description = "The modern media player for macOS";

oops. Sorry. That's a mistake. Thanks for catching. will fix
