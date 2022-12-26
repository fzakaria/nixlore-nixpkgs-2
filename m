From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libusb1 - enable build with examples
Date: Mon, 26 Dec 2022 22:29:08 +0000
Message-ID: <207381.c1365490276@nixpkgs.nixlore.dev>
In-Reply-To: <207381@nixpkgs.nixlore.dev>
References: <207381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207381#issuecomment-1365490276
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I usually don't explain it anymore. You messed up a staging rebase (which is fairly easy to get wrong tbh), causing lots of people to be subscribed to the (for them irrelevant) PR. There is no way you can unsubscribe others which causes loads of people to get notified whenever you do anything to the PR in the future.
The only solution is to close it and create a new PR that goes directly to the correct branch or where you rebase properly.

You can check the proper rebase instructions in the CONTRIBUTING.md in the root of the repository. It's not very obvious but it's the only way to prevent unnecessary pings unfortunately.
