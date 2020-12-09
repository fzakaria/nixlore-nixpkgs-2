From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: revert fmt to supported version
Date: Wed, 09 Dec 2020 00:52:21 +0000
Message-ID: <106387.rc538920728@nixpkgs.nixlore.dev>
In-Reply-To: <106387.patch.7cfe87b8319b@nixpkgs.nixlore.dev>
References: <106387@nixpkgs.nixlore.dev> <106387.patch.7cfe87b8319b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106387#discussion_r538920728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -45,4 +45,8 @@ in
>      version = "7.1.3";
>      sha256 = "08hyv73qp2ndbs0isk8pspsphdzz5qh8czl3wgyxy3mmif9xdg29";
>    };
> +  fmt_7_0_1 = generic {

```suggestion
  fmt_7_0 = generic {
```
