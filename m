From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Fri, 12 Apr 2024 00:59:43 +0000
Message-ID: <206378.c2050784185@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2050784185
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: I got it fixed! I had to tell PrismLauncher to update the Java path, doing so fixed the issues!

Strange, but appeared to have worked for me, too. I just went into the Settings -> Java --> Auto-Detect --> Select Java 17 again. Probably because we're pointing to a specific /nix/store/ path for java that might change. Appreciate the tip.
