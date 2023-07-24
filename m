From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 07:54:55 +0000
Message-ID: <244737.c1647400510@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647400510
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question: do you have `/run/wrappers` and `/nix/store` in your `/etc/fstab`?

If not, why would you expect `systemd-fstab-generator` to add these filesystems as dependencies of `initrd-fs.target`?
