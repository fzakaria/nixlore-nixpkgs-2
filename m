From: "cornerman" <cornerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: channel 22.05 broken for nvidia_x11{,_beta} users
Date: Sun, 27 Nov 2022 14:02:30 +0000
Message-ID: <200415.c1328253738@nixpkgs.nixlore.dev>
In-Reply-To: <200415@nixpkgs.nixlore.dev>
References: <200415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200415#issuecomment-1328253738
X-GitHub-Login: cornerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this issue as well and cannot downgrade to kernel 5.15, because my xserver would not start then. I do not remember exactly, but there was an issue between the kernel 5.15 and 5.18. I previously got it working with 5.18, but now that it is end-of-life, I cannot use any configuration.

For now, I have disabled the nvidia driver and just use the intel driver, but there hardware acceleration is not working.

Anything that I can do?

Edit: I got it working by using the unstable channel (`https://nixos.org/channels/nixos-unstable`)
