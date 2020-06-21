From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Mesa drivers break with patchelf 0.11
Date: Sun, 21 Jun 2020 05:59:06 +0000
Message-ID: <91145.c647083176@nixpkgs.nixlore.dev>
In-Reply-To: <91145@nixpkgs.nixlore.dev>
References: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-647083176
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say this particular failure mode is unlikely to hit anything else. The only other thing I know that reads build-id notes is gdb (when using external symbol files), so maybe this patchelf bug could make using gdb on nixos harder for some users. I don't think it's worth worrying about that one.
