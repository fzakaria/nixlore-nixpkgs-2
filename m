From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: fix homepage
Date: Wed, 29 Dec 2021 01:52:34 +0000
Message-ID: <152464.rc776123886@nixpkgs.nixlore.dev>
In-Reply-To: <152464.patch.57c1ae58486b@nixpkgs.nixlore.dev>
References: <152464@nixpkgs.nixlore.dev> <152464.patch.57c1ae58486b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152464#discussion_r776123886
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
> @@ -74,7 +74,7 @@ let
>            with a lot of ergonomic improvements and configurability
>            that may be familiar to people coming from IDEs or other REPLs such as IPython or Zsh.
>          '';
> -        homepage = "https://www.lihaoyi.com/Ammonite/";
> +        homepage = "https://github.com/com-lihaoyi/Ammonite";

```suggestion
        homepage = "https://ammonite.io/";
```
