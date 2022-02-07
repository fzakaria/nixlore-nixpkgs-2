From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove unfree HDCP blob from arm-trusted-firmware, closes #148890
Date: Mon, 07 Feb 2022 21:41:34 +0000
Message-ID: <158310.c1031958096@nixpkgs.nixlore.dev>
In-Reply-To: <158310@nixpkgs.nixlore.dev>
References: <158310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158310#issuecomment-1031958096
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I included the patch in the commit, rather than hash-referencing https://gitlab.com/vicencb/kevinboot/-/blob/master/atf.patch because minor changes to the ATF Makefile result in the original patch not applying correctly.

If you prefer I could find a way to minimize the committed patch so it only affects the Makfiles, and hash-reference vinceb's gitlab repo for the `.c` file changes.  But I figured if we have to have a patch in nixpkgs anyways we might as well put all the changes in one place.

The RK3399 firmware is extremely stable; Rockchip is focused on their newer chips at this point.  Any future merge conflicts should involve only the Makefiles (which ARM does seem to fiddle with now and then), and should be very straightforward to resolve.
