From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium - NVIDIA - unable to use hardware acceleration on X11.
Date: Sat, 13 Jan 2024 21:21:39 +0000
Message-ID: <209101.c1890772001@nixpkgs.nixlore.dev>
In-Reply-To: <209101@nixpkgs.nixlore.dev>
References: <209101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209101#issuecomment-1890772001
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jkozak From my experience you're likely to hit this issue sooner or later with NixOS. Hardware Acceleration is bound to break when you have multiple versions of libraries which are responsible for it. It's a consequence of how NixOS' packaging system is designed for reproducibility.

https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1528163161

You might have more luck with sticking to stable channel and cherry-picking packages from Unstable branch..

I personally quit NixOS and started using OSTree + Podman. Couldn't be happier ;)
