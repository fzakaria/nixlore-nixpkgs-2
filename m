From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 07 Feb 2023 06:01:50 +0000
Message-ID: <165188.c1420243627@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1420243627
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @thiagokokada for rebasing this. I added a small fix that I think was missed in the rebase.

I tested it out locally.  Unfortunately I still get a full Xorg crash whenever I unplug a display attached to the NVIDIA card.  But I agree. Even if this isn't perfect, it should be merged.  If this is working for others I'm quite happy.  I still think this should be used with caution since it seems to vary in how well it works for users.

I would like to say though.  I tried out wayland too just now and seems to be getting better.  It handles unplugging displays but offloading isn't working for me for any non-trivial OpenGL application (glxgears works). One day, hopefully wayland can truly replace Xorg.
