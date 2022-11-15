From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Tue, 15 Nov 2022 11:25:49 +0000
Message-ID: <197254.c1315174927@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1315174927
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, [here](https://github.com/util-linux/util-linux/blob/441f9b9303d015f1777aec7168807d58feacca31/lib/mangle.c#L60) is the code in `util-linux` that parses fstab. It actually translates all `\[...]` sequences where `[..]` is three octal values.
