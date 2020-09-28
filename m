From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.3.0 -> 6.6.0
Date: Mon, 28 Sep 2020 22:03:29 +0000
Message-ID: <98937.c700308313@nixpkgs.nixlore.dev>
In-Reply-To: <98937@nixpkgs.nixlore.dev>
References: <98937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98937#issuecomment-700308313
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer thanks for checking! I see that `virt-manager-qt` was [already failing on master](https://hydra.nixos.org/job/nixpkgs/trunk/virt-manager-qt.x86_64-linux).

I do see ofborg reporting between 500 and 1000 packages on darwin need to be rebuild (likely due to the `darwin.developer_cmds` change). So I think it's better to retarget this to `staging`.
