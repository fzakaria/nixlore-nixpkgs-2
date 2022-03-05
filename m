From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No longer able to download Nvidia Video Codec SDK
Date: Sat, 05 Mar 2022 17:51:17 +0000
Message-ID: <150830.c1059804830@nixpkgs.nixlore.dev>
In-Reply-To: <150830@nixpkgs.nixlore.dev>
References: <150830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150830#issuecomment-1059804830
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if it does use requireFile the file it would require is no longer available, and newer versions seem to have a different internal layout. And beyond that, why is it required? A quick look at how Arch Linux does it indicates that all the files we need are included in `nvidia-utils` which is a subset of the driver itself. Once you install [nvidia-utils](https://archlinux.org/packages/extra/x86_64/nvidia-utils/) video encoding on nvidia GPU's works.
