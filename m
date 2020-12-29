From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: fix Exec paths in further desktop files
Date: Tue, 29 Dec 2020 17:15:02 +0000
Message-ID: <107761.c752167878@nixpkgs.nixlore.dev>
In-Reply-To: <107761@nixpkgs.nixlore.dev>
References: <107761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107761#issuecomment-752167878
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, the latest recommendation is to not use absolute paths in the Exec= directive. Rationale: .desktop files are often copied to $HOME/... for auto-starting, which means they bit-rot...

@bjornfor Good point! Stumbled upon some stale desktop files (next to also a few symlinks) in my user's autostart folder as well and wondered, whether I actually copied them there at some point in the past. So if actually some apps copy their own desktop file to enable autostart, this makes perfect sense.

Will follow up with a fix for this issue :smile:
