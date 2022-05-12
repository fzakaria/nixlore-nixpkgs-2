From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit: init at 3.2.0
Date: Thu, 12 May 2022 02:23:35 +0000
Message-ID: <172568.r969622990@nixpkgs.nixlore.dev>
In-Reply-To: <172568@nixpkgs.nixlore.dev>
References: <172568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172568#pullrequestreview-969622990
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes 100+ rebuilds because `commit` is referenced in `pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix`. Not sure if we should give another attribute for this package or resolve the issue on the linux-testing-bcachefs side.
