From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: switch to release tarball & fix cross shebang
Date: Sat, 27 Nov 2021 03:26:39 +0000
Message-ID: <147560.c980494230@nixpkgs.nixlore.dev>
In-Reply-To: <147560@nixpkgs.nixlore.dev>
References: <147560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147560#issuecomment-980494230
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release tarballs include translations:

```
~/tmp/tmp/grub-2.06 $ pwd
/Users/samuel/tmp/tmp/grub-2.06

~/tmp/tmp/grub-2.06 $ find po/ | head -n10
po/
po/de@hebrew.gmo
po/nl.gmo
po/cyrillic.sed
po/pa.gmo
po/ast.gmo
po/sl.gmo
po/eo.gmo
po/ro.po
po/boldquot.sed
```

Compare to the git repo:

 - https://git.savannah.gnu.org/cgit/grub.git/tree/po
