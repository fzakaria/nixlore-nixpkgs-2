From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginxMainline: enable ktls support
Date: Wed, 24 Nov 2021 17:48:16 +0000
Message-ID: <147027.c978098124@nixpkgs.nixlore.dev>
In-Reply-To: <147027@nixpkgs.nixlore.dev>
References: <147027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147027#issuecomment-978098124
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah sorry I think I was unclear with my statement there. I'd prefer if enabling ktls failed the eval instead of nginx starting because this can hint the user that something will break if they try to activate this option with their current choice of the nginx package.
