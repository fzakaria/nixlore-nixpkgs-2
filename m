From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Mon, 10 Apr 2023 07:53:06 +0000
Message-ID: <223729.c1501516553@nixpkgs.nixlore.dev>
In-Reply-To: <223729@nixpkgs.nixlore.dev>
References: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729#issuecomment-1501516553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's close this.  The `mesaPackage` option was reverted in PR #225325.

There will most likely be some related followups.  I even fear that at some point the mismatch between libgbm and drivers might be an issue (as libgbm is pure now and drivers from the OS, by default).
