From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Wed, 04 Jan 2023 15:09:18 +0000
Message-ID: <208614.c1371049274@nixpkgs.nixlore.dev>
In-Reply-To: <208614@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#issuecomment-1371049274
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it appears that its running out of memory
```
vm-test-run-installer-simpleUefiGrubSpecialisation> machine # building '/nix/store/i6l9z9rvjkflvbdapn8shfby7q709603-nixos-manual-html.drv'...
vm-test-run-installer-simpleUefiGrubSpecialisation> machine # [   81.680032] xsltproc invoked oom-killer: gfp_mask=0x1100dca(GFP_HIGHUSER_MOVABLE|__GFP_ZERO), order=0, oom_score_adj=0
```

i've pushed a fix
