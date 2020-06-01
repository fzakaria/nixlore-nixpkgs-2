From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Mon, 01 Jun 2020 20:03:07 +0000
Message-ID: <89179.c637073116@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-637073116
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see the issue now, though I don't see a way round it other than putting a big warning somewhere that this overwrite exists. The home-manager module will say that setting  `package` to `null` is recommended if using the nixos option
