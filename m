From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (complicated) GUI applications running through Rosetta segfault
Date: Tue, 07 Feb 2023 18:26:55 +0000
Message-ID: <209242.c1421256151@nixpkgs.nixlore.dev>
In-Reply-To: <209242@nixpkgs.nixlore.dev>
References: <209242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209242#issuecomment-1421256151
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running this:

```
nix shell nixpkgs#patchelf # Or try installing patchelf into your systemPackages
$(patchelf --print-interpreter $(which spotify)) spotify
```
