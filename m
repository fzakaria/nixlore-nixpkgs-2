From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Sun, 21 Dec 2025 05:30:07 +0000
Message-ID: <171136.c3678475905@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-3678475905
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After just setting `services.fprintd.enable = true;` in 25.11, I'm seeing Linux vterms require a fingerprint with no apparent option to enter a password, while swaylock waits 30(?) seconds *after* I enter a password to see if I want to also enter a fingerprint. Not sure if this is exactly what the OP experienced, but neither of these behaviors are great.
