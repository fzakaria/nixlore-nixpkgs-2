From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jflap: refactoring, add xdg desktop item
Date: Tue, 12 Jul 2022 17:49:48 +0000
Message-ID: <173905.rc919249676@nixpkgs.nixlore.dev>
In-Reply-To: <173905.patch.4990b535abd4@nixpkgs.nixlore.dev>
References: <173905@nixpkgs.nixlore.dev> <173905.patch.4990b535abd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173905#discussion_r919249676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/jflap/default.nix b/pkgs/applications/science/programming/jflap/default.nix
> @@ -1,32 +1,67 @@
> [...]
>  
>    meta = with lib; {
>      description = "GUI tool for experimenting with formal languages topics";
>      homepage = "https://www.jflap.org/";
>      license = licenses.unfree;
> -    maintainers = [ maintainers.grnnja ];
> +    maintainers = with maintainers; [ grnnja yuu ];
>      platforms = platforms.all;

Thats wrong. It is at most jre9.meta.platforms.
