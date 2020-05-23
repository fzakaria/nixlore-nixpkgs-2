From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1: Fix for pkgsMusl
Date: Sat, 23 May 2020 16:56:52 +0000
Message-ID: <88692.c633094428@nixpkgs.nixlore.dev>
In-Reply-To: <88692@nixpkgs.nixlore.dev>
References: <88692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88692#issuecomment-633094428
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably go to the `staging` branch due to the high number of rebuilds. (Though I'm actually not sure why it's causing mass rebuilds, since it should only affect the `pkgsMusl` case...)

Edit: Oh, because it's just rebootstrapping the musl toolchain; that makes sense. I don't think Hydra builds `pkgsMusl` anyway, so this should be fine, but I feel out of my depth at this point and this entire post could be full of lies.
