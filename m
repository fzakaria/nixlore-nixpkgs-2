From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Sat, 26 Sep 2020 13:31:23 +0000
Message-ID: <91674.c699496126@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699496126
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark You're right. @Sorixelle's patch works, and the GUI loads without setting `LD_LIBRARY_PATH`. The error from patchelf I got previously was due to mistaken use of the `--set-interpreter` option.
