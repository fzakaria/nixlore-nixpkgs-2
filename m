From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subnetcalc: init at 2.4.19
Date: Sun, 24 Apr 2022 16:07:49 +0000
Message-ID: <170104.rc857148058@nixpkgs.nixlore.dev>
In-Reply-To: <170104.patch.c60d862933db@nixpkgs.nixlore.dev>
References: <170104@nixpkgs.nixlore.dev> <170104.patch.c60d862933db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170104#discussion_r857148058
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/subnetcalc/default.nix b/pkgs/tools/networking/subnetcalc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +      IPv6 address and netmask or prefix length, it calculates network address,
> +      broadcast address, maximum number of hosts and host address range. Also,
> +      it prints the addresses in binary format for better understandability.
> +      Furthermore, it prints useful information on specific address types (e.g.
> +      type, scope, interface ID, etc.).
> +    '';
> +    homepage = "https://www.uni-due.de/~be0001/subnetcalc/";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```
It seems to be licensed as GPL3+: https://github.com/dreibh/subnetcalc/blob/master/src/subnetcalc.cc#L8
