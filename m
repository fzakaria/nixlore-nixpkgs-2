From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 82 and firefox-bin 82 do not run under Wayland when LTO is enabled
Date: Thu, 22 Oct 2020 23:50:00 +0000
Message-ID: <101429.c714822713@nixpkgs.nixlore.dev>
In-Reply-To: <101429@nixpkgs.nixlore.dev>
References: <101429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101429#issuecomment-714822713
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I can confirm this happening. For some reason my `firefox-wayland` now defaults to X11 unless I unset `DISPLAY` (which comes from yet to figure out locations).
