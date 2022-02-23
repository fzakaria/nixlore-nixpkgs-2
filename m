From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 23 Feb 2022 21:14:49 +0000
Message-ID: <140792.c1049222474@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-1049222474
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`9p` read performance is not so bad, what woes in those Ruby=on-Rails cases are `opendir` and `stat`
NixOS might add some extension to `9p` to improve it given read-only and same-timestamp properties of Nix Store.
Once upon a time there was a NixOS patch to `9p` kernel module
