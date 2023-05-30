From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Tue, 30 May 2023 04:15:34 +0000
Message-ID: <123725.c1567733493@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1567733493
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tstat I just attempted it tonight, but I ran into a roadblock which is that compiling the kernel requires the `big-parallel` feature and I don't have that (I'm using a hacky Docker setup to build for `aarch64-linux` so I don't have to build on my rpi). Is there any binary cache available?
