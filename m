From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 7.1.2.2 -> 7.1.3.2
Date: Thu, 06 May 2021 19:32:34 +0000
Message-ID: <121916.c833803618@nixpkgs.nixlore.dev>
In-Reply-To: <121916@nixpkgs.nixlore.dev>
References: <121916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121916#issuecomment-833803618
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Built and run successfully.
* Works with input methods on Fcitx (dvorak and fcitx-chewing).
* Takes more than 2 hours and more than 8 GiB of RAM to build.

```
3 packages built:
libreoffice-fresh libreoffice-fresh-unwrapped libreoffice-qt
```

```
[nix-shell:~/.cache/nixpkgs-review/pr-121916-1]$ type -p libreoffice | xargs dirname | xargs -I{} nix path-info -S "{}/.."
/nix/store/6zxvxihqmjqv5sc00n3vgh8xprb7h52z-libreoffice-7.1.3.2  2596421768
```
