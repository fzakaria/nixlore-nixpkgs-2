From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.nautilus: use the gtk4 FileChooser settings schema (fixes crash-on-start)
Date: Sat, 22 Oct 2022 09:17:41 +0000
Message-ID: <195985.c1287691615@nixpkgs.nixlore.dev>
In-Reply-To: <195985@nixpkgs.nixlore.dev>
References: <195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195985#issuecomment-1287691615
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is merged upstream now. i don't know much about the GNOME release cycle, but i _think_ the fix made it in before the 43.1 cut, meaning the issue this PR addresses should be fixed when we bump nixpkgs 43.0 -> 43.1.

ordinarily i'd close this PR now, but i see it's marked as a 22.11 blocker and i don't know the workflow around that. if it's still open by the time 43.1 is merged into nixpkgs i'll come back and close this after confirming the fix.
