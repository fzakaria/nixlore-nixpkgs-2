From: "bouchardm" <bouchardm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxClient --vmsvga fails
Date: Sat, 07 Oct 2023 23:33:13 +0000
Message-ID: <147971.c1751859600@nixpkgs.nixlore.dev>
In-Reply-To: <147971@nixpkgs.nixlore.dev>
References: <147971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147971#issuecomment-1751859600
X-GitHub-Login: bouchardm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.xserver.displayManager.gdm.enable = false` also fix it for me (on a fresh nixos 23.05 install)
