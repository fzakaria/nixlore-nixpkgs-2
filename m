From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.temperusb: init at 1.6.0
Date: Sun, 25 Sep 2022 11:20:24 +0000
Message-ID: <192874.rc979393436@nixpkgs.nixlore.dev>
In-Reply-To: <192874.patch.39d4474dc542@nixpkgs.nixlore.dev>
References: <192874@nixpkgs.nixlore.dev> <192874.patch.39d4474dc542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192874#discussion_r979393436
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temperusb/default.nix b/pkgs/development/python-modules/temperusb/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pyusb
> +  ];
> +
> +  # Module has no tests which are shipped and source is not tagged
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    " temperusb "

```suggestion
    "temperusb"
```
