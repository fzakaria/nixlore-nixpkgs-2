From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsonpath: 0.6.1 -> 0.7.0
Date: Sat, 02 Sep 2023 17:10:16 +0000
Message-ID: <252952.c1703890729@nixpkgs.nixlore.dev>
In-Reply-To: <252952@nixpkgs.nixlore.dev>
References: <252952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252952#issuecomment-1703890729
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a hash mismatch, maybe upstream recreated the tag:
```
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.7.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/9xdb6z3r72p6blxm4annqvqi0xpxrqz0-source.drv':
         specified: sha256-Nufkn7jQH4kk4igG3ppVlbrNtDMTZkwAq5OK13ETtTg=
            got:    sha256-j63pHun++3qYTj5oRThEO5PYI/x41ynAR9UqaWBcGlU=
error: 1 dependencies of derivation '/nix/store/s8g1c27ick1h12j2bhaqgzcrncgfw8s2-rsonpath-0.7.0-vendor.tar.gz.drv' failed to build
```
