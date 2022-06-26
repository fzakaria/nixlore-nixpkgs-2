From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/hedgedoc: Do not set StateDirectory to an absolute path"
Date: Sun, 26 Jun 2022 16:47:24 +0000
Message-ID: <179168.c1166584936@nixpkgs.nixlore.dev>
In-Reply-To: <179168@nixpkgs.nixlore.dev>
References: <179168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179168#issuecomment-1166584936
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but `cfg.workDir` was a directory which existed before. `/var/lib/hedgedoc` is the place where the hedgedoc stuff should be stored (not in a tmpdir) [in my opinion] (cc @Lassulus)
