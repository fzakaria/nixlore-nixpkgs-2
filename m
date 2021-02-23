From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: 0.9.8 -> 0.9.9
Date: Tue, 23 Feb 2021 06:19:10 +0000
Message-ID: <114076.c783939979@nixpkgs.nixlore.dev>
In-Reply-To: <114076@nixpkgs.nixlore.dev>
References: <114076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114076#issuecomment-783939979
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114076` at 4a5d311d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- grub2_pvgrub_image <https://gist.github.com/6b5844e408738a178c5795919ff1b34c>
- grub2_xen <https://gist.github.com/a599803b196df9c77747a721522aebbf>

  10 packages built:

- creep <https://gist.github.com/6a75cdd7ae281027d72396aef211ce2c>
- envypn-font <https://gist.github.com/ec47cbf7334b280e1fb192b0081ea0c4>
- grub2 <https://gist.github.com/4d968d5d45a56ce73780023623fecf63> (grub2_full ,grub2_light)
- grub2_efi <https://gist.github.com/63726341bdfaa0d0a1d103f6da481bdd>
- hylafaxplus <https://gist.github.com/68d69f37540d6a1578bfa6ee1a4a0419>
- libfaketime <https://gist.github.com/6cec232e827e74a5b88f9dd2747e21c7>
- siji <https://gist.github.com/2ae54bfd01c6b237db7f372de700a325>
- ucs-fonts <https://gist.github.com/18c4b5b215b6fef361406d2470732744>
- unifont <https://gist.github.com/84eb93cb3cd8cd7183e4983ca24bd64e>
- woeusb <https://gist.github.com/63f847916d2ab6132d51f1c0c374046e>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libfaketime/default.nix:13:5:
```
   |
13 |     ./no-date-in-gzip-man-page.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libfaketime/default.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
