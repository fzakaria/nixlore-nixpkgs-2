From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 08 Dec 2023 02:32:35 +0000
Message-ID: <177272.c1846461158@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1846461158
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and @piegamesde sat together at NixCon to discuss this, but my conclusion there was that `mkDerivation`'s code is very messy, and this PR makes the mess worse. It would take considerable effort to make it not messy, but I think that's what we need if we want to have any chance of maintaining this over time. And I think currently @piegamesde's priorities are with https://github.com/NixOS/rfcs/pull/166
