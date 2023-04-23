From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Arianna
Date: Sun, 23 Apr 2023 20:13:41 +0000
Message-ID: <227816.rc1174637156@nixpkgs.nixlore.dev>
In-Reply-To: <227816.patch.86a0f9ea8d16@nixpkgs.nixlore.dev>
References: <227816@nixpkgs.nixlore.dev> <227816.patch.86a0f9ea8d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227816#discussion_r1174637156
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kirigami-addons/default.nix b/pkgs/development/libraries/kirigami-addons/default.nix
> @@ -12,14 +12,14 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "invent.kde.org";
>      owner = "libraries";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-2s9ShwYd2hOb18WRA2nLst6Q4UBHvFL+g7Grpjclz9I=";
> +    sha256 = "sha256-ObbpM1gVVFhOIHOla5YS8YYe+JoPgdZ8kJ356wLTJq4=";

```suggestion
    hash = "sha256-ObbpM1gVVFhOIHOla5YS8YYe+JoPgdZ8kJ356wLTJq4=";
```
