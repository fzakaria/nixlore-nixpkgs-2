From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_libreoffice-fresh_7.5.4.1_=E2=86=92_7.6.2?=
Date: Thu, 28 Sep 2023 19:22:24 +0000
Message-ID: <257657.c1739881196@nixpkgs.nixlore.dev>
In-Reply-To: <257657@nixpkgs.nixlore.dev>
References: <257657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257657#issuecomment-1739881196
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar

I totally would help testing, it's just that I'm still kind of a newbie and haven't personally built anything  as complex as libreoffice.

If I try to build it as usual using `nix-build -E 'let pkgs = import <nixpkgs> { }; in pkgs.callPackage ./default.nix {}'`, I get:
```
error:
       … while calling the 'abort' builtin

         at /nix/store/9gzb6bb0ghi5njm63sghyl7ia47n1ncn-source/lib/customisation.nix:173:65:

          172|
          173|     in if missingArgs == [] then makeOverridable f allArgs else abort error;
             |                                                                 ^
          174|

       error: evaluation aborted with the following error message: 'Function called without required argument "ArchiveZip" at /home/yt/code/libreoffice/nixpkgs/pkgs/applications/office/libreoffice/default.nix:10'
```
