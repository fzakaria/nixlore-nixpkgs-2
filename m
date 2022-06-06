From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfscrape: init at 2.1.1
Date: Mon, 06 Jun 2022 15:13:13 +0000
Message-ID: <176416.rc890256184@nixpkgs.nixlore.dev>
In-Reply-To: <176416.patch.565ca6ad83d2@nixpkgs.nixlore.dev>
References: <176416@nixpkgs.nixlore.dev> <176416.patch.565ca6ad83d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176416#discussion_r890256184
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfscrape/default.nix b/pkgs/development/python-modules/cfscrape/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Anorov/cloudflare-scrape";
> +    description = "A Python module to bypass Cloudflare's anti-bot page";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];

i believe it's best to refer to platforms as the variables in lib/systems/doubles.nix, e.g. platforms.linux
