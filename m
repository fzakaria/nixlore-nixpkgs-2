From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sun, 14 Dec 2025 21:43:27 +0000
Message-ID: <225743.c3652229334@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3652229334
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, it looks like you guys are getting test failures in unrelated packages. I don't think this has anything to do with the libcamera bump, it seems that your machines just have lower specs than the hydra builders and aren't able to handle the tests. For now, I'd recommend continuing to disable tests on these like I did for gtksourceview5 above, and hopefully you're able to proceed to a bootable system.
