From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace insync-portable 1.x with insync-headless 3.x
Date: Fri, 27 Nov 2020 08:39:47 +0000
Message-ID: <104515.c734715549@nixpkgs.nixlore.dev>
In-Reply-To: <104515@nixpkgs.nixlore.dev>
References: <104515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104515#issuecomment-734715549
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aristidb @benley Thanks to tinywrkb, that helped me in the insync forums, I could get the headless version to work. It seems that the binary will not work unless its located at /usr/bin/insync-headless. Therefore, I had to put it in an FHS, and as soon as I did that, it started to work.

What's currently missing in my repo is a NixOS module with a service, tough.
