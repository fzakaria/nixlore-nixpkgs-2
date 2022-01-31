From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtiofsd: init at 1.0.0
Date: Mon, 31 Jan 2022 17:46:06 +0000
Message-ID: <155770.c1026042639@nixpkgs.nixlore.dev>
In-Reply-To: <155770@nixpkgs.nixlore.dev>
References: <155770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155770#issuecomment-1026042639
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this different from the `virtiofsd` in `qemu`?
```
ckie@cookiemonster ~ -> nix-locate virtiofsd
qemu.out                                        388,864 x /nix/store/xzcjc3jypyrhfnwci6bykjvn461hqlcp-qemu-6.0.0/libexec/virtiofsd
qemu.out                                         24,287 r /nix/store/xzcjc3jypyrhfnwci6bykjvn461hqlcp-qemu-6.0.0/share/doc/qemu/qemu/tools/virtiofsd.html
qemu.out                                          4,207 r /nix/store/xzcjc3jypyrhfnwci6bykjvn461hqlcp-qemu-6.0.0/share/man/man1/virtiofsd.1.gz
qemu.out                                            156 r /nix/store/xzcjc3jypyrhfnwci6bykjvn461hqlcp-qemu-6.0.0/share/qemu/vhost-user/50-qemu-virtiofsd.json
```
