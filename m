From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octoprint not building on unstable/master for aarch64-linux due to sarge test failing
Date: Sun, 26 Dec 2021 23:08:31 +0000
Message-ID: <152226.c1001253196@nixpkgs.nixlore.dev>
In-Reply-To: <152226@nixpkgs.nixlore.dev>
References: <152226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152226#issuecomment-1001253196
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short follow up:
The reason the test fail, are a strict timeout setting (first for an echo command, second for a timeout test). Increasing the timeout make the test pass on raspberry pi and with binfmt/qemu.
