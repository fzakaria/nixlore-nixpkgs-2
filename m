From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Wed, 03 Mar 2021 17:52:57 +0000
Message-ID: <113958.c789934003@nixpkgs.nixlore.dev>
In-Reply-To: <113958@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#issuecomment-789934003
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ma27 I think I might have done it wrong. I just used the latest `nixos-unstable-small`, and then set the package to the one in this PR (version 21).

Then I got this out 

```
Mar 03 10:06:18 toffee php-fpm[16193]: [03-Mar-2021 10:06:18] NOTICE: PHP message: PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/ixcm7yfd5f6y15k53lmaxra4rb1j76yi-php-7.4.15-imagick-3.4.4/lib/php/extensions/php.so' (tried: /nix/store/ixcm7yfd5f6y15k53lmaxra4rb1j76yi-php-7.4.15-imagick-3.4.4/lib/php/extensions/php.so (/nix/store/ixcm7yfd5f6y15k53lmaxra4rb1j76yi-php-7.4.15-imagick-3.4.4/lib/php/extensions/php.so: cannot open shared object file: No such file or directory), /nix/store/18rr3d4vm65yaxcfisxx8kxjviqyyq8h-php-7.4.15/lib/php/extensions//nix/store/ixcm7yfd5f6y15k53lmaxra4rb1j76yi-php-7.4.15-imagick-3.4.4/lib/php/extensions/php.so.so (/nix/store/18rr3d4vm65yaxcfisxx8kxjviqyyq8h-php-7.4.15/lib/php/extensions//nix/store/ixcm7yfd5f6y15k53lmaxra4rb1j76yi-php-7.4.15-imagick-3.4.4/lib/php/extensions/php.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
```

But that might just be how that works.
