From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Mon, 02 Oct 2023 22:48:21 +0000
Message-ID: <258680.c1743877487@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1743877487
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests I managed to run and failed prior to something starting to compile firefox and me realizing this is absolutely a hydra-requiring task:
- /nix/store/0604s4qllgbidl8lk1s1landm0wx8dad-vm-test-run-qemu-vm-restrictnetwork.drv
- /nix/store/06b20phngwjph1hx34fvzj0q73lgiq7a-vm-test-run-rss2email.drv
- /nix/store/06phq00lx028ca6zxfl47r2iva6qp6ww-vm-test-run-systemd-networkd-dhcpserver.drv
- /nix/store/07pz2q32lhy0dqdcs63pgwqx805g4cy0-vm-test-run-paperless.drv
- /nix/store/094cnijjhv78yjcz4ia9wbrxidjr1nq8-vm-test-run-zrepl.drv

Tests that seem to just be flaky/unrelated broken?
- /nix/store/1l9ws129lraf63k1mvvb8pk1cnimh0vy-vm-test-run-pgjwt.drv
- /nix/store/1x1bnhnjlr00gv10vv6nlwvjrj89mm68-vm-test-run-ec2-nixops-userdata.drv
- /nix/store/23z9h56svc6y7a3npn0lnd8rxx0gn94z-vm-test-run-pipewire-0.3.80.drv
- /nix/store/3hch77akk3b83yd4kr67kagnjkskzady-vm-test-run-seafile.drv
