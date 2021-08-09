From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Mon, 09 Aug 2021 23:04:11 +0000
Message-ID: <118650.c895607572@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-895607572
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So controlling the window type on a notification turn out that on X11 is revealed as empty.
Follows wold,possibly incorrect speculation: this suggest that the Notification role somehow is broken and on X11 the broken role behaves like a notification but on Wayland it behaves like a normal window.
