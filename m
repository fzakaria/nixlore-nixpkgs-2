From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: ensure conf var and conf run dirs exist
Date: Sun, 01 Dec 2024 07:41:39 +0000
Message-ID: <255509.r2471328762@nixpkgs.nixlore.dev>
In-Reply-To: <255509@nixpkgs.nixlore.dev>
References: <255509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255509#pullrequestreview-2471328762
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would recommend using systemd's tmpfiles functionality instead, it is more reliable.
