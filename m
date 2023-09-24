From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid fails on Pinephone under Cage due to binderfs error
Date: Sun, 24 Sep 2023 20:58:22 +0000
Message-ID: <255048.c1732667928@nixpkgs.nixlore.dev>
In-Reply-To: <255048@nixpkgs.nixlore.dev>
References: <255048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255048#issuecomment-1732667928
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a Wayland related issue while running under Cage. It's different from yours, though. Could you try launching with Weston instead? There may also be a problem with your kernel configuration or graphics. I tried running Waydroid on a PinePhone once, but it did not have enought RAM. Could you check that `ANDROID_BINDER_IPC` and `ANDROID_BINDERFS` are set in `/proc/config.gz` ?
