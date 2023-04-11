From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio permission denied[13]
Date: Tue, 11 Apr 2023 14:05:24 +0000
Message-ID: <224895.c1503421970@nixpkgs.nixlore.dev>
In-Reply-To: <224895@nixpkgs.nixlore.dev>
References: <224895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224895#issuecomment-1503421970
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe i fixed it, by adding `pkgs.openocd` to `services.udev.packages`
