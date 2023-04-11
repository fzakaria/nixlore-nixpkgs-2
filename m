From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `scribus --version` crashes
Date: Tue, 11 Apr 2023 15:40:00 +0000
Message-ID: <225751.c1503635070@nixpkgs.nixlore.dev>
In-Reply-To: <225751@nixpkgs.nixlore.dev>
References: <225751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225751#issuecomment-1503635070
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for taking a look into this issue. 

Indeed, running `DISPLAY=:0 scribus --version` in TTY shell works for me too, while running it inside Konsole (KDE) on my desktop fails like above. I can also confirm that running `scribus --version` inside TTY shell crashes even further.

For my goal it would be great to have something which makes `scribus --version` work on the normal desktop (KDE Plasma for my case), so that I can make it work inside inkscape
