From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Use the root= cmdline option
Date: Sat, 16 Aug 2025 20:06:40 +0000
Message-ID: <217171.c3193881804@nixpkgs.nixlore.dev>
In-Reply-To: <217171@nixpkgs.nixlore.dev>
References: <217171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217171#issuecomment-3193881804
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have the `boot.initrd.systemd.root` option to choose between `root=fstab` and `root=gpt-auto`, and I think it's going to remain that way.
