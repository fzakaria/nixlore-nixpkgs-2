From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: systemd sandbox
Date: Tue, 26 Jan 2021 23:43:19 +0000
Message-ID: <93277.c767903310@nixpkgs.nixlore.dev>
In-Reply-To: <93277@nixpkgs.nixlore.dev>
References: <93277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93277#issuecomment-767903310
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patchset would need some fixing.

Note: `AmbientCapabilities = [];` is not equal to `AmbientCapabilities = "";`.
