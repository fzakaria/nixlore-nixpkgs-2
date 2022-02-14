From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: 1.16.0 -> 1.17.0
Date: Mon, 14 Feb 2022 07:59:24 +0000
Message-ID: <159640.c1038766354@nixpkgs.nixlore.dev>
In-Reply-To: <159640@nixpkgs.nixlore.dev>
References: <159640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159640#issuecomment-1038766354
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the `python310Packages.gpgme` still fails as:

```
gpgme> checking for a Python interpreter with version >= 2.7... none
gpgme> checking for a Python interpreter with version >= 3.4... none
gpgme> checking for a Python interpreter with version >= 3.5... none
gpgme> checking for a Python interpreter with version >= 3.6... none
gpgme> checking for a Python interpreter with version >= 3.7... none
gpgme> checking for a Python interpreter with version >= 3.8... none
gpgme> checking for a Python interpreter with version >= 3.9... none
gpgme> checking for a Python interpreter with version >= all... none
gpgme> configure: error:
gpgme> ***
gpgme> *** Please install the python development packages.
```
