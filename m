From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kturtle: update homepage
Date: Wed, 29 Dec 2021 00:59:44 +0000
Message-ID: <152490.rc776116234@nixpkgs.nixlore.dev>
In-Reply-To: <152490.patch.441a30ab24d8@nixpkgs.nixlore.dev>
References: <152490@nixpkgs.nixlore.dev> <152490.patch.441a30ab24d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152490#discussion_r776116234
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kturtle.nix b/pkgs/applications/kde/kturtle.nix
> @@ -3,7 +3,7 @@
>  mkDerivation {
>    pname = "kturtle";
>    meta = with lib; {
> -    homepage = "https://kde.org/applications/en/utilities/org.kde.kturtle";
> +    homepage = "https://invent.kde.org/education/kturtle";

I saw similar PR (#151714) changing the homepage to apps.kde.org so I am not sure which one is better.

```suggestion
    homepage = "https://apps.kde.org/kturtle/";
```
