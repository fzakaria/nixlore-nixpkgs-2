From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 20:59:49 +0000
Message-ID: <135828.c928274047@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928274047
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The revision might not be enough, at least I can't find any definite information saying 1.4 boards only use C0 SoCs... 

We should be able to just read the same register TianoCore does though. 

I'm still trying to figure out if ft_board_setup is called in the generic boot process, but honestly it might be easier to just look at the log once I get the board hooked up to a display again. 

Either way, I should probably go sleep now and figure this out tomorrow.
