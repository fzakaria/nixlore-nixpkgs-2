From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 21:50:24 +0000
Message-ID: <135828.c928322534@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928322534
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it is actually reading the data we need, we just can't get to it in a reasonable way - there's no good place to get a reference to the MMC device. It might actually be easier to just copy the value from the innate DT... anyway, that's definitely going to have to wait until tomorrow.
