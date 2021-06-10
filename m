From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cherrytree: 0.39.4 -> 0.99.37
Date: Thu, 10 Jun 2021 16:06:41 +0000
Message-ID: <126490.rc649327696@nixpkgs.nixlore.dev>
In-Reply-To: <126490.patch.dad76cf9da17@nixpkgs.nixlore.dev>
References: <126490@nixpkgs.nixlore.dev> <126490.patch.dad76cf9da17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126490#discussion_r649327696
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cherrytree/default.nix b/pkgs/applications/misc/cherrytree/default.nix
> @@ -31,7 +59,8 @@ python2Packages.buildPythonApplication rec {
>        you have scattered around your hard drive can be conveniently placed into
>        a Cherrytree document where you can easily find it.
>      '';
> -    homepage = "http://www.giuspen.com/cherrytree";
> +    homepage = "https://www.giuspen.com/cherrytree";
> +    changelog = "https://raw.githubusercontent.com/giuspen/cherrytree/${version}/changelog.txt";
>      license = licenses.gpl3;

The license is `GPLv3+` according to the [file headers](https://github.com/giuspen/cherrytree/blob/master/src/ct/ct_actions.h#L8-L11).

```suggestion
    license = licenses.gpl3Plus;
```
