From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font rendering issue on Brave/Chromium on nixos unstable
Date: Thu, 26 Jan 2023 17:01:49 +0000
Message-ID: <207984.c1405314887@nixpkgs.nixlore.dev>
In-Reply-To: <207984@nixpkgs.nixlore.dev>
References: <207984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207984#issuecomment-1405314887
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks more like a DPI scaling issue than a font issue. Stuff besides fonts is looking rough in those screenshots. Looks like you're running 200% scaling.

What's your display setup? One monitor or more?
Are you running wayland or X11?
What does firefox say its Window Protocol is in `about:support`?
