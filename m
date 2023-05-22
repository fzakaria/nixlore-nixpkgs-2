From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.basement: mark broken on i686-linux
Date: Mon, 22 May 2023 21:59:02 +0000
Message-ID: <233483.c1558077548@nixpkgs.nixlore.dev>
In-Reply-To: <233483@nixpkgs.nixlore.dev>
References: <233483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233483#issuecomment-1558077548
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m fine with the change for the release-23.05 branch, but make sure to implement it using the configuration-*.nix files. hackage-packages.nix is a generated file and may be regenerated, rolling back manual changes.
