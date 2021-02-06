From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: 0.2.0 -> 0.2.1
Date: Sat, 06 Feb 2021 19:04:04 +0000
Message-ID: <112148.c774526016@nixpkgs.nixlore.dev>
In-Reply-To: <112148@nixpkgs.nixlore.dev>
References: <112148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112148#issuecomment-774526016
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is a vendor folder with just a git submodule.
I think deleteVendor = true; allowed me to get the sha for the new vendor
Then when I removed it, because the sha was in my nix-store it just used that before checking if there was the pre-existing vendor
