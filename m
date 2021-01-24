From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Sun, 24 Jan 2021 14:13:12 +0000
Message-ID: <110394.c766354835@nixpkgs.nixlore.dev>
In-Reply-To: <110394@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#issuecomment-766354835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious how you found out zigbee2mqtt was the problem here - `nix-env -f . -qaP --xml --out-path --show-trace --meta` works without problems for me so didn't give any insight.

When running nixpkgs-review I got this. It prevents unstable from advancing and got reverted previously.
