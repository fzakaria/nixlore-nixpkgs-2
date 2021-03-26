From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.5.2.1-1
Date: Fri, 26 Mar 2021 09:00:33 +0000
Message-ID: <117646.rc602114924@nixpkgs.nixlore.dev>
In-Reply-To: <117646.patch.e87e9f5255fb@nixpkgs.nixlore.dev>
References: <117646@nixpkgs.nixlore.dev> <117646.patch.e87e9f5255fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117646#discussion_r602114924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,20 +1,26 @@
> [...]
>    pname = "ly";
> -  version = "0.2.1";
> +
> +  hardeningDisable = [ "all" ];
> +
> +  nativeBuildInputs = [ git ];
> +
> +  buildInputs = [ stdenv libxcb linux-pam ncurses ];

```suggestion
  buildInputs = [ libxcb linux-pam ncurses ];
```
