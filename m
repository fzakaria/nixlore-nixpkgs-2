From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Wed, 09 Feb 2022 18:32:25 +0000
Message-ID: <158025.c1034070837@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1034070837
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with c7d68f57c842d56046d31688dee4e0956bc90438, I also ran into this problem, but I globally installed swaylock (e.g. `programs.sway.enable=true;`); a caveat however is that I use swaylock via swayidle, which gets started via user' systemd, and messes with the `PATH` variable...
reverting to d6e2f44abc6fbd71a167d297368bdba69aee1714 fixed it for me...
