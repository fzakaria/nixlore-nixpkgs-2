From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neard: fix build
Date: Sun, 05 Dec 2021 07:49:00 +0000
Message-ID: <147756.c986182812@nixpkgs.nixlore.dev>
In-Reply-To: <147756@nixpkgs.nixlore.dev>
References: <147756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147756#issuecomment-986182812
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the programs that were broken by this (e.g. `$out/lib/neard/neard-ui.py`) are tucked away in a subdirectory so I do not blame you for not noticing. I would not know about it either if I did not try to switch this package to python3 in the past.
