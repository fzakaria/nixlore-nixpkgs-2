From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 13 Nov 2020 04:46:54 +0000
Message-ID: <89775.c726505323@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-726505323
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerGuteMoritz Just regenerated the repo.json.

@jmorag Try the latest commit. I found a bug in the generator script that was messing up the emulator repo JSON, and compose-android-packages.nix hadn't been updated with the latest available version. With the latest changes, your shell.nix works.
