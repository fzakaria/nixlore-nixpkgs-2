From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 14:02:30 +0000
Message-ID: <136897.c913673490@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#issuecomment-913673490
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/55531
this format looks quite good
```
  mfcl3770cdwlpr = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw/default.nix { }).driver;
  mfcl3770cdwcupswrapper = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw/default.nix { }).cupswrapper;
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
