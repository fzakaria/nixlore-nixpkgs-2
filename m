From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.avr.buildPackages.gcc: workaround log limit on hydra
Date: Wed, 25 Aug 2021 20:30:10 +0000
Message-ID: <135692.c905851946@nixpkgs.nixlore.dev>
In-Reply-To: <135692@nixpkgs.nixlore.dev>
References: <135692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135692#issuecomment-905851946
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the only missing part is to do the same for gcc 11 as well; otherwise we'll most likely run into the problem again when we update the default.
