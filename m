From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Fri, 10 May 2024 23:41:39 +0000
Message-ID: <199024.c2105385695@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2105385695
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try nouveau at first and it worked, but even normal web browsing felt noticeably sluggish (it's a 4K monitor, I guess it's just a lot of pixels to push around).

I didn't know about the pci powerstate thing, though. As I understand it, nouveau runs the dgpu at a fixed low clock speed, and the proprietary driver can adjust it? But you're saying I can just set it to a fixed higher speed and things will be faster? I'm usually plugged in and don't mind some extra power consumption, so that sounds promising for my situation.
