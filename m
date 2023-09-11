From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnglab: 0.5.0 -> 0.5.2
Date: Mon, 11 Sep 2023 20:27:08 +0000
Message-ID: <253747.c1714530985@nixpkgs.nixlore.dev>
In-Reply-To: <253747@nixpkgs.nixlore.dev>
References: <253747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253747#issuecomment-1714530985
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As ofBorg says, the fetch has a different hash on *-darwin, probably because of some edge-case file naming.  FYI, consequently the build can get failed for any platform on Hydra, as fixed-output derivations behave that way in there, e.g. https://hydra.nixos.org/build/234767293
