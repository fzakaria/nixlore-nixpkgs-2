From: "piemadd" <piemadd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs-16_x: 16.5.0 -> 16.6.1
Date: Mon, 09 Aug 2021 04:07:22 +0000
Message-ID: <133214.c894936320@nixpkgs.nixlore.dev>
In-Reply-To: <133214@nixpkgs.nixlore.dev>
References: <133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133214#issuecomment-894936320
X-GitHub-Login: piemadd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense, I've had some similar issues with Python on Ubuntu-based distros due to 3.6 being the default, so I see how that could happen. Seems like the fail in the darwin tests was from a failed network connection though, not anything programmatic, weird.
