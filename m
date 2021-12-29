From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klettres: update homepage
Date: Wed, 29 Dec 2021 01:53:58 +0000
Message-ID: <152488.rc776124084@nixpkgs.nixlore.dev>
In-Reply-To: <152488.patch.1b8c414047eb@nixpkgs.nixlore.dev>
References: <152488@nixpkgs.nixlore.dev> <152488.patch.1b8c414047eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152488#discussion_r776124084
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/klettres.nix b/pkgs/applications/kde/klettres.nix
> @@ -3,7 +3,7 @@
>  mkDerivation {
>    pname = "klettres";
>    meta = with lib; {
> -    homepage = "https://kde.org/applications/en/utilities/org.kde.klettres";
> +    homepage = "https://invent.kde.org/education/klettres";

https://github.com/NixOS/nixpkgs/pull/152490#discussion_r776116234

```suggestion
    homepage = "https://apps.kde.org/klettres/";
```
