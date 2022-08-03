From: "karthanistyr" <karthanistyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling rustc-1.60.0 fails (build on x86_64, target aarch64, QEMU)
Date: Wed, 03 Aug 2022 12:14:52 +0000
Message-ID: <183956.c1203870645@nixpkgs.nixlore.dev>
In-Reply-To: <183956@nixpkgs.nixlore.dev>
References: <183956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183956#issuecomment-1203870645
X-GitHub-Login: karthanistyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks a lot for this, i did actually confuse things in my attempt. Removing the QEMU layer allowed things to progress further and while I'm hitting #182287 right now, I guess I can use either unstable or wait for #182521 to make it to 22.05 proper.
