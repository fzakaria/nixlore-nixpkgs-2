From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-sparsify -- libguestfs: error: cannot find any suitable libguestfs supermin, fixed or old-style appliance on LIBGUESTFS_PATH
Date: Tue, 08 Jun 2021 14:13:53 +0000
Message-ID: <112920.c856805473@nixpkgs.nixlore.dev>
In-Reply-To: <112920@nixpkgs.nixlore.dev>
References: <112920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112920#issuecomment-856805473
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this today too:

```
[nix-shell:~]$ virt-sparsify --compress tadar.qcow2 tadar.qcow2c
[   0.3] Create overlay file in /home/cadey/tmp to protect source disk
[   0.4] Examine source disk
.virt-sparsify-wrapped: error: libguestfs error: cannot find any suitable
libguestfs supermin, fixed or old-style appliance on LIBGUESTFS_PATH
(search path:
/nix/store/r0a5l4q7gbz80k8z9lqxr6g1ac7i3b6r-libguestfs-1.40.2/lib64/guestfs)

If reporting bugs, run .virt-sparsify-wrapped with debugging enabled and
include the complete output:

  .virt-sparsify-wrapped -v -x [...]
```
