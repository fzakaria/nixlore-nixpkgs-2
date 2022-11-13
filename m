From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneDNN: 2.3.2 -> 2.5.2
Date: Sun, 13 Nov 2022 15:28:12 +0000
Message-ID: <200665.c1312756602@nixpkgs.nixlore.dev>
In-Reply-To: <200665@nixpkgs.nixlore.dev>
References: <200665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200665#issuecomment-1312756602
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I zoned out, saw all the CI was green, and clicked the merge button without thinking!  You need to bump the sha256 in the fetchFromGitHub to update the fixed output derivation.  Change it to something like `sha256 = "sha256-HHHHHHHHH/6UkAxz/KDFb/gyX2SI1S2GwgXAXSTU/c=";`, try a build, and it'll tell you the answer.
