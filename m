From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ofborg: aarch64-darwin builders are not timing out
Date: Mon, 02 May 2022 19:48:45 +0000
Message-ID: <170816.c1115295020@nixpkgs.nixlore.dev>
In-Reply-To: <170816@nixpkgs.nixlore.dev>
References: <170816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170816#issuecomment-1115295020
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The boxes had an old Nix version, so I updated them to the latest in `nixpkgs-unstable` (2.8.0). Hopefully this fixes the GC issues -- the queue is (slowly...) shrinking now. I'll check in on it again tomorrow morning to make sure it's still fine.
