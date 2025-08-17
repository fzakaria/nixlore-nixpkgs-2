From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-based initrd: missing kernel modules for fs with type "auto"
Date: Sun, 17 Aug 2025 22:54:46 +0000
Message-ID: <225352.c3194705464@nixpkgs.nixlore.dev>
In-Reply-To: <225352@nixpkgs.nixlore.dev>
References: <225352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225352#issuecomment-3194705464
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if `boot.initrd.supportedFilesystems` is empty. But `auto` is entirely reasonable as long as the initrd does support whatever file system it happens to find on the device at runtime.
