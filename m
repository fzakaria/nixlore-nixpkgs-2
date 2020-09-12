From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: drop protobuf override
Date: Sat, 12 Sep 2020 23:30:10 +0000
Message-ID: <97870.c691572063@nixpkgs.nixlore.dev>
In-Reply-To: <97870@nixpkgs.nixlore.dev>
References: <97870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97870#issuecomment-691572063
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildtested using `nix-build -E "with import ./. {}; home-assistant.override { extraPackages = ps: [ ps.aioesphomeapi ]; }"`.
