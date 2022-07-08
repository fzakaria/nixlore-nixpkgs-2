From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pinentry-rofi
Date: Fri, 08 Jul 2022 14:47:49 +0000
Message-ID: <180728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180728
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
It's a pinentry app, using rofi.

I [tried](https://paste.gurkan.in/ethical-baboon.nix), but failed with (pls ignore metadata on that derivation, was testing):

```
$ pinentry-rofi
Backtrace:
          11 (primitive-load "/nix/store/gw1lycgjmk7lxyk6nszwxy2gsnz…")
In ice-9/eval.scm:
   721:20 10 (primitive-eval (use-modules (ice-9 getopt-long) (# …) …))
In ice-9/psyntax.scm:
  1262:36  9 (expand-top-sequence ((use-modules (ice-9 #) (# #) #)) _ …)
  1209:24  8 (parse _ (("placeholder" placeholder)) ((top) #(# # …)) …)
   285:10  7 (parse _ (("placeholder" placeholder)) (()) _ c&e (eval) …)
In ice-9/boot-9.scm:
  3377:20  6 (process-use-modules _)
   222:29  5 (map1 (((ice-9 getopt-long)) ((ice-9 format)) ((#))))
   222:29  4 (map1 (((ice-9 format)) ((pinentry-rofi))))
   222:17  3 (map1 (((pinentry-rofi))))
  3378:31  2 (_ ((pinentry-rofi)))
   2803:6  1 (resolve-interface _ #:select _ #:hide _ #:prefix _ # _ …)
In unknown file:
           0 (scm-error misc-error #f "~A ~S" ("no code for modu…" …) …)

ERROR: In procedure scm-error:
no code for module (pinentry-rofi)
```

**Metadata**

* homepage URL: https://github.com/plattfot/pinentry-rofi
* source URL: https://github.com/plattfot/pinentry-rofi/tags
* license: gpl-3+
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180728
