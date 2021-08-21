From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.5.3 -> 1.6.1
Date: Sat, 21 Aug 2021 01:24:09 +0000
Message-ID: <132164.c903031284@nixpkgs.nixlore.dev>
In-Reply-To: <132164@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164#issuecomment-903031284
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went that route (aggressively unpinning dependencies) a while ago but you really need the older flask version, otherwise blueprints error out, and that means you need to override all palletsprojects packages.
