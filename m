From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Tue, 29 Nov 2022 08:46:16 +0000
Message-ID: <160802.c1330282794@nixpkgs.nixlore.dev>
In-Reply-To: <160802@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#issuecomment-1330282794
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error occurred when I was trying to build NixOS from `github:zhaofengli/nixpkgs/binfmt-qemu-static`. Adding `numaSupport = false` to `user-binfmt.nix` may solve the problem. 
![图片](https://user-images.githubusercontent.com/102890144/204480690-504c8a09-bde0-4f3f-9859-69868c44451c.png)
