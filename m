From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Dart Sass
Date: Fri, 28 Oct 2022 09:03:03 +0000
Message-ID: <144600.c1294730847@nixpkgs.nixlore.dev>
In-Reply-To: <144600@nixpkgs.nixlore.dev>
References: <144600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144600#issuecomment-1294730847
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `nodePackages.sass` is now using `dart-sass`

```
    "sass-1.32.12" = {
      name = "sass";
      packageName = "sass";
      version = "1.32.12";
      src = fetchurl {
        url = "https://registry.npmjs.org/sass/-/sass-1.32.12.tgz";
        sha512 = "zmXn03k3hN0KaiVTjohgkg98C3UowhL1/VSGdj4/VAAiMKGQOE80PFPxFP2Kyq0OUskPKcY5lImkhBKEHlypJA==";
      };
    };
    "sass-1.55.0" = {
      name = "sass";
      packageName = "sass";
      version = "1.55.0";
      src = fetchurl {
        url = "https://registry.npmjs.org/sass/-/sass-1.55.0.tgz";
        sha512 = "Pk+PMy7OGLs9WaxZGJMn7S96dvlyVBwwtToX895WmCpAOr5YiJYEUJfiJidMuKb613z2xNWcXCHEuOvjZbqC6A==";
      };
    };
```

see homepage:
https://registry.npmjs.org/sass/
