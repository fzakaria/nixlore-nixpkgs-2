From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: fix initrd-fstab generation for bind mounts
Date: Thu, 04 Aug 2022 02:42:01 +0000
Message-ID: <185089.c1204691065@nixpkgs.nixlore.dev>
In-Reply-To: <185089@nixpkgs.nixlore.dev>
References: <185089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185089#issuecomment-1204691065
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both approaches are kinda a hack, I'm not aware whether any other filesystems also takes a path as the device argument, anyway we can always add more workaround later.
