From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable on 23.05 breaks raid configurations
Date: Sun, 14 Jan 2024 22:28:43 +0000
Message-ID: <236213.c1891092746@nixpkgs.nixlore.dev>
In-Reply-To: <236213@nixpkgs.nixlore.dev>
References: <236213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236213#issuecomment-1891092746
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I think we just need to implement the `stateVersion` thing described above, so that swraid is enabled by default on old systems, and detected by `nixos-generate-config` for new systems
