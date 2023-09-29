From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelldap: 1.4.0 -> 1.5.1
Date: Fri, 29 Sep 2023 18:09:29 +0000
Message-ID: <257777.rc1341668465@nixpkgs.nixlore.dev>
In-Reply-To: <257777.rc1341596415@nixpkgs.nixlore.dev>
References: <257777@nixpkgs.nixlore.dev> <257777.rc1341596415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257777#discussion_r1341668465
X-GitHub-Login: yu-re-ka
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

Yeah, let's try it. If ofborg can build darwin why not include it, and if not, set `broken = stdenv.isDarwin;`
