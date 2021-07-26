From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesystems: mount-pstore.service improvements
Date: Mon, 26 Jul 2021 15:35:19 +0000
Message-ID: <124431.c886808960@nixpkgs.nixlore.dev>
In-Reply-To: <124431@nixpkgs.nixlore.dev>
References: <124431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124431#issuecomment-886808960
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, this breaks the unstable-small channel: https://hydra.nixos.org/eval/1689382 -> https://nix-cache.s3.amazonaws.com/log/2wi0635565fzq9pjx410cipmfqggj4qk-vm-test-run-installer-simple.drv
