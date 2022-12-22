From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs/fix attrsets
Date: Thu, 22 Dec 2022 14:19:28 +0000
Message-ID: <207227.rc1055511445@nixpkgs.nixlore.dev>
In-Reply-To: <207227.patch.5ff21bfc73f5@nixpkgs.nixlore.dev>
References: <207227@nixpkgs.nixlore.dev> <207227.patch.5ff21bfc73f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207227#discussion_r1055511445
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -116,6 +114,8 @@ rec {
>  
>       You can omit the default path if the name of the option is also attribute path in nixpkgs.
>  
> +     Type: mkPackageOption :: pkgs -> string -> { default :: [string], example :: null | string | [string] } -> option

moved the type comment. Because nixdoc had trouble parsing it. -> easiest fix right now.  I will improve nixdoc later.
