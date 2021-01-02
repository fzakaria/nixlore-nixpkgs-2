From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs1770gain: 0.5.2 -> 0.7.0
Date: Sat, 02 Jan 2021 13:58:40 +0000
Message-ID: <90504.c753476994@nixpkgs.nixlore.dev>
In-Reply-To: <90504@nixpkgs.nixlore.dev>
References: <90504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90504#issuecomment-753476994
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, thats indeed pretty bonkers,
I would follow other distributions (like termux https://github.com/termux/termux-packages/issues/4455) and remove the package altogether. It doesn't seem to be needed by anything besides beets which seems to have switched to supporting ffmpeg for this functionality.
