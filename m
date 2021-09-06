From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 13:54:07 +0000
Message-ID: <136897.c913668065@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#issuecomment-913668065
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be packaged like how was done here?
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/cups/drivers/mfc9140cdnlpr/default.nix
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/cups/drivers/mfc9140cdncupswrapper/default.nix

Actually I've just copypasted and fixed the driver for one of HL printers. I believe that both the packages are necessary for the printer to work, so it makes no sense to split them.
