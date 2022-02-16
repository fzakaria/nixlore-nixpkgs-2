From: "jailuthra" <jailuthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snd-usb-audio fails to resume after suspend in kernel 5.16
Date: Wed, 16 Feb 2022 05:59:10 +0000
Message-ID: <157755.c1041137836@nixpkgs.nixlore.dev>
In-Reply-To: <157755@nixpkgs.nixlore.dev>
References: <157755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157755#issuecomment-1041137836
X-GitHub-Login: jailuthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed upstream https://bugzilla.kernel.org/show_bug.cgi?id=215561 - I assume it'll take some time to become a part of a release.
