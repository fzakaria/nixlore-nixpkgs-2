From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Sun, 07 Nov 2021 15:01:06 +0000
Message-ID: <136537.rc744271333@nixpkgs.nixlore.dev>
In-Reply-To: <136537.patch.12e9ffc2db66@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev> <136537.patch.12e9ffc2db66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#discussion_r744271333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -26,18 +26,20 @@
> [...]
> -    domain = "source.puri.sm";
> -    owner = "Librem5";
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0igap5ynq269xqaky6fqhdg2dpsvxa008z953ywa4s5b5g5dk3dd";
> +    rev = "${version}";

```suggestion
    rev = version;
```
