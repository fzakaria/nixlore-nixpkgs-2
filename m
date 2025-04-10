From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot rewrites all boot files on every rebuild.
Date: Thu, 10 Apr 2025 06:41:38 +0000
Message-ID: <226168.c2791714448@nixpkgs.nixlore.dev>
In-Reply-To: <226168@nixpkgs.nixlore.dev>
References: <226168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226168#issuecomment-2791714448
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 It is certainly very slow, yes. I can even notice on my desktop that has a fast SSD, but it's especially noticeable on slower storage like systems that boot from SD cards. And although SSDs are generally far more durable these days, there's still storage out there that shouldn't endure any more writes than necessary.
