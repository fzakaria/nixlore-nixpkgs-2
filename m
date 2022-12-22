From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs/fix attrsets
Date: Thu, 22 Dec 2022 17:11:16 +0000
Message-ID: <207227.rc1055674041@nixpkgs.nixlore.dev>
In-Reply-To: <207227.patch.5ff21bfc73f5@nixpkgs.nixlore.dev>
References: <207227@nixpkgs.nixlore.dev> <207227.patch.5ff21bfc73f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207227#discussion_r1055674041
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -413,7 +414,7 @@ rec {
>         => { name = "some"; value = 6; }
>  
>       Type:
> -       nameValuePair :: String -> Any -> AttrSet
> +      nameValuePair :: String -> Any -> { name :: String, value :: Any }

I think the `Type` should be moved one character to the left here, same for the `Example` above
