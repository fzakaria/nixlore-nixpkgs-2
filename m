From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Tue, 01 Nov 2022 18:46:37 +0000
Message-ID: <199024.c1298959473@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-1298959473
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you are correct.  That xrandr command is turning on reverse prime sync.  the `G0` is specific to reverse prime. https://us.download.nvidia.com/XFree86/Linux-x86_64/515.57/README/primerenderoffload.html

If I remember right, it will be `NVIDIA-0` if it's not using reverse prime. (aka prime sync)
