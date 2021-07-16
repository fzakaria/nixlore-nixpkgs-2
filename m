From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkcut does not start CUPS print jobs
Date: Fri, 16 Jul 2021 08:10:29 +0000
Message-ID: <130351.c881261854@nixpkgs.nixlore.dev>
In-Reply-To: <130351@nixpkgs.nixlore.dev>
References: <130351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130351#issuecomment-881261854
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that as a workaround you can likely use the USB-to-serial device directly as a serial interface without going through CUPS - I'm pretty sure that's the setup in https://github.com/bibliotheekdeventer/makersplaats/blob/master/images/configuration.nix / https://github.com/bibliotheekdeventer/makersplaats/blob/master/images/inkcut.device.json .

We should still fix it so it also works via CUPS, of course :)
