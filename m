From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: fix error of gvim when guiSupport = false
Date: Fri, 26 Jun 2020 11:01:50 +0000
Message-ID: <91150.c650120485@nixpkgs.nixlore.dev>
In-Reply-To: <91150@nixpkgs.nixlore.dev>
References: <91150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91150#issuecomment-650120485
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I can confirm once again, that this issue is blocking me from updating to latest unstable. It still perplexes me that I didn't experience this in the past, when I disabled gui support. @arcnmx do you experience this error as well?

```
patchelf: getting info about '/nix/store/sjfqj8zhj0qrp01w53j35raj822ry8la-vim_configurable-8.2.0701/bin/gvim': No such file or directory
```
