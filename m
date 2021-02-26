From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: support -m32 on ppc64le
Date: Fri, 26 Feb 2021 19:42:54 +0000
Message-ID: <112843.c786855632@nixpkgs.nixlore.dev>
In-Reply-To: <112843@nixpkgs.nixlore.dev>
References: <112843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112843#issuecomment-786855632
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do we compile grub2 on x86_64 then? Because a quick look indicates that
```
gcc  -x c -m32 - <<< 'void main() {}'
```
fails in `nix-shell -p stdenv`...
