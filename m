From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Thu, 03 Mar 2022 10:55:52 +0000
Message-ID: <147596.c1057923783@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-1057923783
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CajuM I'm` having the same issue as the above poster.  

Here's the logcat output:
https://gist.github.com/tgunnoe/72f772084b676fc8b70bc7c271440112

I tried switching from nixos-unstable's latest kernel to xanmod and added `"binder_linux" `to `boot.kernelModules`, troubleshooted with directory steps above, etc.  Not sure what's missing
