From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.6.1 -> 0.7.0, bcc 0.23.0 -> 0.24.0
Date: Fri, 11 Feb 2022 10:24:30 +0000
Message-ID: <159173.c1036058385@nixpkgs.nixlore.dev>
In-Reply-To: <159173@nixpkgs.nixlore.dev>
References: <159173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159173#issuecomment-1036058385
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] But OfBorg says that the test is syntactically broken:
```
/nix/store/q2qfw74idwq6vv1qnsfnwksm2bp7f13v-nixos-test-driver-bpf/test-script:15:54: EOL while scanning string literal
print(machine.succeed("bpftrace -e 'kprobe:schedule {
                                                     ^
builder for '/nix/store/1sgzb74q90347vgnkb2h8bg68iymlgfj-nixos-test-driver-bpf.drv' failed with exit code 1
```
