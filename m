From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hercules-ci-agent: Work around corrupted file on cache.nixos.org
Date: Wed, 03 May 2023 09:53:58 +0000
Message-ID: <229546.c1532748560@nixpkgs.nixlore.dev>
In-Reply-To: <229546@nixpkgs.nixlore.dev>
References: <229546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229546#issuecomment-1532748560
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `haskell.lib.compose.triggerRebuild i drv` is a dedicated helper for this purpose — seems like peti already had this problem a few times back in the day.
