From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-commenter: add darwin platform
Date: Thu, 10 Dec 2020 16:46:18 +0000
Message-ID: <106556.rc540327232@nixpkgs.nixlore.dev>
In-Reply-To: <106556.rc540252449@nixpkgs.nixlore.dev>
References: <106556@nixpkgs.nixlore.dev> <106556.rc540252449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106556#discussion_r540327232
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-commenter/default.nix b/pkgs/development/tools/github-commenter/default.nix
> @@ -20,6 +20,6 @@ buildGoPackage rec {
>      license = licenses.asl20;
>      homepage = "https://github.com/cloudposse/github-commenter";
>      maintainers = [ maintainers.mmahut ];
> -    platforms = platforms.linux;
> +    platforms = with platforms; linux ++ darwin;

yeah, I've already done that in my other contributions
