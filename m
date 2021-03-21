From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] greetd: init at 0.7.0
Date: Sun, 21 Mar 2021 23:05:37 +0000
Message-ID: <102242.rc598353033@nixpkgs.nixlore.dev>
In-Reply-To: <102242.patch.fdcb6d18dc13@nixpkgs.nixlore.dev>
References: <102242@nixpkgs.nixlore.dev> <102242.patch.fdcb6d18dc13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102242#discussion_r598353033
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gtkgreet/default.nix b/pkgs/os-specific/linux/gtkgreet/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    scdoc
> +  ];
> +
> +  mesonFlags = [
> +    "-Dlayershell=enabled"
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
