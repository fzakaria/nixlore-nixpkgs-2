From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/tomcat:_configure_default_group_and_fix_b?= =?utf-8?q?roken_default_package_=E2=80=A6?=
Date: Sun, 13 Mar 2022 13:00:44 +0000
Message-ID: <163716.rc825445104@nixpkgs.nixlore.dev>
In-Reply-To: <163716.rc825323245@nixpkgs.nixlore.dev>
References: <163716@nixpkgs.nixlore.dev> <163716.rc825323245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163716#discussion_r825445104
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -127,7 +127,7 @@ in
>        webapps = mkOption {
>          type = types.listOf types.path;
>          default = [ tomcat.webapps ];
> -        defaultText = literalExpression "[ pkgs.tomcat85.webapps ]";
> +        defaultText = literalExpression "[ pkgs.tomcat9.webapps ]";

That's indeed not a bad suggestion. I've just amended the commit again :)
