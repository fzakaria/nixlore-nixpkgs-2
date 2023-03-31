From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Respect global config.cudaSupport
Date: Fri, 31 Mar 2023 17:30:49 +0000
Message-ID: <224068.c1492333319@nixpkgs.nixlore.dev>
In-Reply-To: <224068@nixpkgs.nixlore.dev>
References: <224068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224068#issuecomment-1492333319
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samuela @ConnorBaker here goes the more controversial one: should we make a config.mklSupport, and default to config.cudaSupport -> config.mklSupport?

Maybe let's save that for a future PR? Is there not a situation in which someone might want `cudaSupport` but not `mklSupport`?
