From: "DChalcraft" <DChalcraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 5.0.3 -> 6.0.4
Date: Thu, 15 Jun 2023 20:37:03 +0000
Message-ID: <237929.c1593693751@nixpkgs.nixlore.dev>
In-Reply-To: <237929@nixpkgs.nixlore.dev>
References: <237929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237929#issuecomment-1593693751
X-GitHub-Login: DChalcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>because the sha256 values for columnar & manticoresearch are unchanged, this just fetches the old versions out of the nix store and rebuilds them

Ahh, thanks - I assumed there was something wrong with my setup so spent some time removing and rebuilding nixpkgs etc as the output of `nix-shell -p nixpkgs-review  --run "nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/237929"` seemed to imply that manticoresearch had been rebuilt, but the version was still 5.0.3.
