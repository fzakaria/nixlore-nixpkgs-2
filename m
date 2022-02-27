From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: 0.108 -> 0.109
Date: Sun, 27 Feb 2022 20:27:45 +0000
Message-ID: <161425.c1053670490@nixpkgs.nixlore.dev>
In-Reply-To: <161425@nixpkgs.nixlore.dev>
References: <161425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161425#issuecomment-1053670490
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only if the build actually uses the configure phase from CMake's setup hook, which it doesn't due to `dontUseCmakeConfigure = true;`. It's needed, trust me :wink:.
