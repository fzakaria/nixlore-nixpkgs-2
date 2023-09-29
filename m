From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelldap: 1.4.0 -> 1.5.1
Date: Fri, 29 Sep 2023 18:07:58 +0000
Message-ID: <257777.rc1341667372@nixpkgs.nixlore.dev>
In-Reply-To: <257777.rc1341596415@nixpkgs.nixlore.dev>
References: <257777@nixpkgs.nixlore.dev> <257777.rc1341596415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257777#discussion_r1341667372
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shelldap/default.nix b/pkgs/tools/misc/shelldap/default.nix
> @@ -1,26 +1,52 @@
> [...]
> -    homepage = "https://bitbucket.org/mahlon/shelldap/";
> +    homepage = "https://github.com/mahlonsmith/shelldap/";
>      description = "A handy shell-like interface for browsing LDAP servers and editing their content";
> +    changelog = "https://github.com/mahlonsmith/shelldap/blob/v${version}/CHANGELOG";
>      license = with licenses; [ bsd3 ];
> -    maintainers = with maintainers; [ tobiasBora ];
> +    maintainers = with maintainers; [ clerie tobiasBora ];
>      platforms = platforms.linux;

In the initial PR the Darwin build was failing:
https://github.com/NixOS/nixpkgs/pull/56933#issuecomment-471206963

So builds got restricted to Linux only:
https://github.com/NixOS/nixpkgs/pull/56933#issuecomment-499298699

I'm not able to test this, but I think it is worth trying building it out on Darwin again.
