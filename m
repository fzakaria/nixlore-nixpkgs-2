From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Sun, 17 Jan 2021 12:53:06 +0000
Message-ID: <109235.c761807695@nixpkgs.nixlore.dev>
In-Reply-To: <109235@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#issuecomment-761807695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109235` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- vlc (vlc_qt5)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

vlc:

Please consider this feature to be alpha:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'configure'
```
Please check the offending substituteInPlace for typos or changes in source.
