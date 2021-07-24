From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: 2.4.1 -> 2.4.2
Date: Sat, 24 Jul 2021 11:46:51 +0000
Message-ID: <131144.c886041773@nixpkgs.nixlore.dev>
In-Reply-To: <131144@nixpkgs.nixlore.dev>
References: <131144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131144#issuecomment-886041773
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think I see the issue here - `fetchAttrs` produces a different result on macos and linux. :shrug: (and even with the appropriate hash the macos build fails anyway so I'll leave it alone)
