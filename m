From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Wed, 12 Jul 2023 02:06:43 +0000
Message-ID: <242952.rc1260475086@nixpkgs.nixlore.dev>
In-Reply-To: <242952.patch.7845969b448d@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.patch.7845969b448d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1260475086
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lunarcalendar/default.nix b/pkgs/development/python-modules/lunarcalendar/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  disabled = pythonOlder "2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "wolfhong";
> +    repo = "LunarCalendar";
> +    rev = "885418ea1a2a90b7e0bbe758919af9987fb2863b";
> +    sha256 = "sha256-AhxCWWqCjlOroqs4pOSZTWoIQT8a1l/D2Rxuw1XUoU8=";

```suggestion
    hash = "sha256-AhxCWWqCjlOroqs4pOSZTWoIQT8a1l/D2Rxuw1XUoU8=";
```
