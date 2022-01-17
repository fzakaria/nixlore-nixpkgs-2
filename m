From: "DiCaius" <DiCaius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `No such file or directory` during postInstall hook of a derivation
Date: Mon, 17 Jan 2022 04:56:37 +0000
Message-ID: <148383.c1014141495@nixpkgs.nixlore.dev>
In-Reply-To: <148383@nixpkgs.nixlore.dev>
References: <148383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148383#issuecomment-1014141495
X-GitHub-Login: DiCaius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl

This is the result of running the command you mentined:
```shell
reading the Nix store...
checking path existence...
path '/nix/store/22si406d5jr6vhmhybh7qvhgd3xpf7vb-texlive-mptopdf-57347' disappeared, but it still has valid referrers!
path '/nix/store/41w4iqkiy7w1px3hwk9d5hxiysv1f7sn-texlive-luaotfload-3.17' disappeared, but it still has valid referrers!
path '/nix/store/7wmg8xwc3r95rriz9ib95g5g333jb3ni-texlive-ly1-47848' disappeared, but it still has valid referrers!
path '/nix/store/88xf3a628gfr9148n3zrnidcrhmmrphm-texlive-mflogo-2.0' disappeared, but it still has valid referrers!
path '/nix/store/angdh5xq7z6m13gfagwq2g239vdz782a-texlive-mfware-57972' disappeared, but it still has valid referrers!
path '/nix/store/m23j067mjhd1f80p3pniqr9zw1yzxy0a-texlive-mfnfss-46036' disappeared, but it still has valid referrers!
path '/nix/store/r9ck3zy2c3bz2l2ghzpss5gazxlmqhzv-texlive-modes-4.2' disappeared, but it still has valid referrers!
path '/nix/store/rhf76avcxz69kmksqhgycplkw7ah1dyp-texlive-makeindex-52851' disappeared, but it still has valid referrers!
path '/nix/store/v0x9qqk4f88a8jfqs37bzpnbjj50lbj9-texlive-luatex-58702' disappeared, but it still has valid referrers!
checking link hashes...
checking store hashes...
warning: not all store errors were fixed
```
The error persists after running the command.
