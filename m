From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 19:09:10 +0000
Message-ID: <135828.c928189765@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928189765
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So uh. I finally got some time to investigate this. I got a bunch of dumps from other people's boards running different distros/firmwares/dtc versions, and my god the DTs are all over the place. It seems like a better approach would be to compare two boards running the exact same software. Unfortunately, I can't get my hands on a B0 stepping board :( Is there anyone with an older board here who would be willing to flash, say, the latest Raspbian image from the website, dump the DT and compare notes?
