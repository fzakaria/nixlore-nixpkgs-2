From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Tue, 16 May 2023 15:24:10 +0000
Message-ID: <232250.r1428852144@nixpkgs.nixlore.dev>
In-Reply-To: <232250@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#pullrequestreview-1428852144
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think putting **hooks** into the [`/etc/libvirt/hooks/<driver>.d/` dir](https://libvirt.org/hooks.html#script-names) is a better UX than putting **one** hook in `/etc/libvirt/hooks/<driver>`.
