From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klipper-firmware not working due to missing board-link directory
Date: Mon, 18 Dec 2023 16:16:59 +0000
Message-ID: <241413.c1860940959@nixpkgs.nixlore.dev>
In-Reply-To: <241413@nixpkgs.nixlore.dev>
References: <241413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241413#issuecomment-1860940959
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't have the printer myself and cannot confirm this.
But according to the [klipper sample config](https://github.com/Klipper3d/klipper/blob/master/config/printer-creality-ender3-v2-neo-2022.cfg) of your printer it states that you should copy the file manually to the sd card.

Please try to flash it similar to https://github.com/NixOS/nixpkgs/issues/241413#issuecomment-1620331923, if it is only the `board-link` issue, we surely can revert the change.
