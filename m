From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: force the user to set system.stateVersion
Date: Wed, 20 Dec 2023 02:37:33 +0000
Message-ID: <149877.c1863761462@nixpkgs.nixlore.dev>
In-Reply-To: <149877@nixpkgs.nixlore.dev>
References: <149877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149877#issuecomment-1863761462
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should do this because `stateVersion` is overall kind of bad and should be replaced with something better, see https://github.com/NixOS/nixpkgs/pull/50112#issuecomment-438769388
