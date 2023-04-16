From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: split headers to "dev" output
Date: Sun, 16 Apr 2023 20:54:01 +0000
Message-ID: <226507.c1510485508@nixpkgs.nixlore.dev>
In-Reply-To: <226507@nixpkgs.nixlore.dev>
References: <226507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226507#issuecomment-1510485508
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`avahi-compat` fails to install headers in a wrong directory:

```
avahi-compat> ln: failed to create symbolic link '/nix/store/p71q03ibn5gccjhw4iqilis6ifvlfznj-avahi-compat-0.8/include/dns_sd.h': No such file or directory
```

Switching to draft.
