From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable intermittent test and fix threejs breakage
Date: Fri, 26 Feb 2021 13:40:51 +0000
Message-ID: <113603.c786654240@nixpkgs.nixlore.dev>
In-Reply-To: <113603@nixpkgs.nixlore.dev>
References: <113603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113603#issuecomment-786654240
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau I didn't find any relevant upstream discussion mentioning the fork, unfortunately. The only thing I know is that https://github.com/mrdoob/three.js/pull/18749 is the PR that motivated the fork. The three.js maintainers are determined to use ES6 modules and I guess Sage hasn't moved to (or doesn't plan to) using modules yet.
