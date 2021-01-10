From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: download error
Date: Sun, 10 Jan 2021 21:55:31 +0000
Message-ID: <108954.c757550701@nixpkgs.nixlore.dev>
In-Reply-To: <108954@nixpkgs.nixlore.dev>
References: <108954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108954#issuecomment-757550701
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lourkeur Sorry, I just ran:
```
nix-channel --update
sudo nix-channel --update
```
and now it builds fine with `nix-shell -p pkgs.tor-browser-bundle-bin`. But I'm a quite confused, I thought updating channels was nothing I should be doing at all with flakes?

`nix shell nixpkgs#tor-browser-bundle-bin` also works, btw.
