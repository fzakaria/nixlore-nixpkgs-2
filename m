From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sun, 21 Nov 2021 14:12:15 +0000
Message-ID: <146784.c974824792@nixpkgs.nixlore.dev>
In-Reply-To: <146784@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#issuecomment-974824792
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One can test firefox-wayland like this:

```
nix-store -r /nix/store/xvsiw2v6nwahqwzs767xl0dj66xkifzv-firefox-94.0.1/ --option binary-caches 'https://cache.nixos.org/ https://mic92.cachix.org/' --option trusted-public-keys 'mic92.cachix.org-1:gi8IhgiT3CYZnJsaW7fxznzTkMUOn1RY4GmXdT/nXYQ='
```

It's the result of this build: https://gitlab.com/Mic92/dotfiles/-/jobs/1804561072#L62
