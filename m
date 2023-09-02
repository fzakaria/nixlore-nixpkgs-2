From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: patches: reorganize and simplify
Date: Sat, 02 Sep 2023 18:26:49 +0000
Message-ID: <250496.c1703906717@nixpkgs.nixlore.dev>
In-Reply-To: <250496@nixpkgs.nixlore.dev>
References: <250496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250496#issuecomment-1703906717
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflict comes from

```nix
(fetchpatch {
  name = "avoid-ustat-glibc-2.28.patch";
  url = "https://gitweb.gentoo.org/proj/gcc-patches.git/plain/4.9.4/gentoo/100_all_avoid-ustat-glibc-2.28.patch?id=55fcb515620a8f7d3bb77eba938aa0fcf0d67c96";
  sha256 = "0b32sb4psv5lq0ij9fwhi1b4pjbwdjnv24nqprsk14dsc6xmi1g0";
})
```
