From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: daisyui
Date: Thu, 03 Aug 2023 22:43:54 +0000
Message-ID: <247043.c1664730092@nixpkgs.nixlore.dev>
In-Reply-To: <247043@nixpkgs.nixlore.dev>
References: <247043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247043#issuecomment-1664730092
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where this package can be used? As a tailwind plugin, viz.:

```nix
pkgs.nodePackages.tailwindcss.overrideAttrs
  (oa: {
    plugins = [
      pkgs.nodePackages."@tailwindcss/aspect-ratio"
      pkgs.nodePackages."@tailwindcss/forms"
      pkgs.nodePackages."@tailwindcss/language-server"
      pkgs.nodePackages."@tailwindcss/line-clamp"
      pkgs.nodePackages."@tailwindcss/typography"
    ];
  })
```
