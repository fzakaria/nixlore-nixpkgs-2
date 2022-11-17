From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.colored-man-pages: init at unstable-2022-04-30
Date: Thu, 17 Nov 2022 16:24:19 +0000
Message-ID: <201645.c1318886274@nixpkgs.nixlore.dev>
In-Reply-To: <201645@nixpkgs.nixlore.dev>
References: <201645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201645#issuecomment-1318886274
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and confirmed to work, with:

```sh
~/src/nixpkgs add-color-man-pages ≡
❯ nix build --impure --expr 'with import ./. {}; wrapFish {
    pluginPkgs = [ fishPlugins.colored-man-pages ];
  }'
~/src/nixpkgs add-color-man-pages ≡
❯ ./result/bin/fish
~/src/nixpkgs add-color-man-pages ≡
❯ man less
```

The man page is then coloured as expected :+1:
