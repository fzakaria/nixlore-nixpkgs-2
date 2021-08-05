From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/zinputrc points to non-existant store path
Date: Thu, 05 Aug 2021 13:10:58 +0000
Message-ID: <132732.c893447283@nixpkgs.nixlore.dev>
In-Reply-To: <132732@nixpkgs.nixlore.dev>
References: <132732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132732#issuecomment-893447283
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pointing to the file directly instead of into a nixpkgs checkout in my 21.05 system:
```
$ ls -la /etc/static/zinputrc
lrwxrwxrwx 1 root root 52 Jan  1  1970 /etc/static/zinputrc -> /nix/store/shng94n86rrp8135zlh95yz2bs4n9rkn-zinputrc
```
