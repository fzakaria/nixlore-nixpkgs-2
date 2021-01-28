From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] openblas: 0.3.10 -> 0.3.12
Date: Thu, 28 Jan 2021 22:36:26 +0000
Message-ID: <108709.c769444858@nixpkgs.nixlore.dev>
In-Reply-To: <108709@nixpkgs.nixlore.dev>
References: <108709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108709#issuecomment-769444858
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think what we would want to do for this backport, is only update the version and hash (and remove the upstreamed patch). The static/shared and split-outputs changes, while beneficial, could potentially cause breakage in package dependees.
