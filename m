From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohomekit: 0.6.11 -> 0.7.14
Date: Wed, 02 Mar 2022 19:19:49 +0000
Message-ID: <160157.c1057291996@nixpkgs.nixlore.dev>
In-Reply-To: <160157@nixpkgs.nixlore.dev>
References: <160157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160157#issuecomment-1057291996
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail due to pytest-aiohttp update requirement, not network access. Updated to 0.7.15 in my home-assistant branch.
