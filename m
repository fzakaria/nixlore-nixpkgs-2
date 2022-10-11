From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2022.07 -> 2022.10
Date: Tue, 11 Oct 2022 20:32:44 +0000
Message-ID: <195240.c1275242622@nixpkgs.nixlore.dev>
In-Reply-To: <195240@nixpkgs.nixlore.dev>
References: <195240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195240#issuecomment-1275242622
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boots on my Raspberry Pi 3B and Zero W, although the serial console is still broken (baud rate is not configured correctly). I suspect this is caused by recent firmware versions that changed the `GET_CLOCK_RATE` API. Possibly relevant issues: https://github.com/raspberrypi/firmware/issues/1619, https://github.com/raspberrypi/firmware/issues/1376
