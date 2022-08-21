From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Sun, 21 Aug 2022 21:36:19 +0000
Message-ID: <187791.c1221625303@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1221625303
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemPackages` have no influence on `/run/opengl-driver*`.  In past I've used `hardware.opengl.package = myMesa;` (and `.package32` variant), but I'm not sure if that's the best way (anymore).
