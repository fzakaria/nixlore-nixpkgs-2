From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/swap: improve randomEncrytion
Date: Sun, 07 May 2023 16:00:44 +0000
Message-ID: <230153.c1537477837@nixpkgs.nixlore.dev>
In-Reply-To: <230153@nixpkgs.nixlore.dev>
References: <230153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230153#issuecomment-1537477837
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up the messy string manipulation, reran tests as above:

```
/nix/store/xf6qqjz17zam7dl761scsdflks6wx81c-vm-test-run-hibernate
/nix/store/b4lkjcwbwnvqvn5jl8h4iwd6kq3d367r-vm-test-run-swap-ab_and_ctrl-as-shift
/nix/store/2qzfgv1lxlpb1bq8g27dildj7ybjky54-vm-test-run-misc
/nix/store/dw5fyixfl180kzbpflkrxjm6dhy2cg06-vm-test-run-swap-file-btrfs
/nix/store/j7bbdizv5rjipv2nyggy7sy9y4c0cdk6-vm-test-run-swap-partition
/nix/store/j55214n466qz7zjamw2wwkv6vsvv8bsz-vm-test-run-swap-random-encryption
/nix/store/58mw97kbryc0d2mf3r7yanqlqc5zi8hb-vm-test-run-zram-generator
```
