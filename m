From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: 4.2.10 -> 5.0.5
Date: Sat, 20 May 2023 19:34:44 +0000
Message-ID: <232607.rc1199651497@nixpkgs.nixlore.dev>
In-Reply-To: <232607.patch.4fe4d9064efd@nixpkgs.nixlore.dev>
References: <232607@nixpkgs.nixlore.dev> <232607.patch.4fe4d9064efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232607#discussion_r1199651497
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/default.nix b/pkgs/applications/version-management/redmine/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  version = "5.0.5";
>    rubyEnv = bundlerEnv {
>      name = "redmine-env-${version}";
>  
>      inherit ruby;
>      gemdir = ./.;
> -    groups = [ "development" "ldap" "markdown" "minimagick" "openid" "test" ];
> +    groups = [ "development" "ldap" "markdown" "common_mark" "minimagick" "test" ];

Just wondering, are the groups development and test needed?
