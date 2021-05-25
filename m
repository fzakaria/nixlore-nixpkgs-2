From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Tue, 25 May 2021 18:39:13 +0000
Message-ID: <122130.c848130985@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-848130985
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it is a problem about video drivers as i don't have any display servers enabled

On the Raspberry Pi family of hardware, with the mainline kernel, the console VTs require the `vc4` kernel to be loaded IIRC. So the console won't be shown without that kernel driver.
