From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: 5.15.3 -> 5.15.5
Date: Thu, 22 Jul 2021 20:59:26 +0000
Message-ID: <131123.rc675158567@nixpkgs.nixlore.dev>
In-Reply-To: <131123.patch.4165c1bd85e5@nixpkgs.nixlore.dev>
References: <131123@nixpkgs.nixlore.dev> <131123.patch.4165c1bd85e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131123#discussion_r675158567
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -55,15 +55,15 @@ let
>      # See https://lists.qt-project.org/pipermail/interest/2021-March/036387.html
>      qtwebengine =
>        let
> -        branchName = "5.15.3";
> -        rev = "a059e7404a6db799f4da0ad696e65ae9c854b4b0";
> +        branchName = "5.15.5";
> +        rev = "9711f64c5082040cb76f6da5ef4a16037dbda08f";

It seems we can use the tags again.

Can you please also remove the comment above (`Even if developed ...`) as it does not seem valid anymore.

```suggestion
        rev = "v${branchName}-lts";
```
