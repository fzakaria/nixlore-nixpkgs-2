From: "armeenm" <armeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1-572-g26966134 -> 11.0
Date: Thu, 05 May 2022 17:30:31 +0000
Message-ID: <164600.c1118862605@nixpkgs.nixlore.dev>
In-Reply-To: <164600@nixpkgs.nixlore.dev>
References: <164600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164600#issuecomment-1118862605
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. `nix build .#apitrace` works fine for me but patching fails when using `nixpkgs-review` as you found out. I'm not sure where that patching is happening because the code in this PR doesn't attempt any patches.
