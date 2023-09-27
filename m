From: "puterboy" <puterboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Wed, 27 Sep 2023 06:01:49 +0000
Message-ID: <243671.c1736754535@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1736754535
X-GitHub-Login: puterboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note you can get resizing to work if you "downgrade" to `VBoxSVGA` (instead of `VMSVGA`) and if you **disable** 3D acceleration.
Still would be good to get this fixed to work with the preferred graphics driver.
