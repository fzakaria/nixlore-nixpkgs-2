From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viber: 13.3.1.22 -> 16.1.0.37
Date: Fri, 19 Nov 2021 15:56:14 +0000
Message-ID: <146492.rc753318536@nixpkgs.nixlore.dev>
In-Reply-To: <146492.rc753226871@nixpkgs.nixlore.dev>
References: <146492@nixpkgs.nixlore.dev> <146492.rc753226871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146492#discussion_r753318536
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -6,12 +6,12 @@
> [...]
> -  version = "13.3.1.22";
> +  version = "16.1.0.37";
>  
>    src = fetchurl {
>      # Official link: https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
> -    url = "http://web.archive.org/web/20210602004133/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
> -    sha256 = "0rs26x0lycavybn6k1hbb5kzms0zzcmxlrmi4g8k7vyafj6s8dqh";
> +    url = "https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";

```
[1/0/12 built, 0.0 MiB DL] building viber.deb:   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--
error: hash mismatch in fixed-output derivation '/nix/store/rfr4cnb75ayw9a7m7lqgrc07rv6vy9wk-viber.deb.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-hOz+EQc2OOlLTPa2kOefPJMUyWvSvrgqgPgBKjWE3p8=
error: 1 dependencies of derivation '/nix/store/ljn54ibr7kxdk933s5dfhddakd5h42np-viber-16.1.0.37.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v5jkqcvzcamz1yblg9aq56312hr37q2q-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rjiyrdnvvibwwa1m0c4va7adnrrxq67r-nixos-system-xps-21.11.20211115.931ab05.drv' failed to build
nixos-config on  main [$!+] took 18m31s ❯
```

downloaded in 19 minutes.
