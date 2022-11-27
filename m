From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: $OWD variable not set
Date: Sun, 27 Nov 2022 19:57:11 +0000
Message-ID: <203330.c1328327271@nixpkgs.nixlore.dev>
In-Reply-To: <203330@nixpkgs.nixlore.dev>
References: <203330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203330#issuecomment-1328327271
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it's just a question of adding `export OWD=$(readlink -f .)` inside appimage-run? If so, would you mind opening a PR?
