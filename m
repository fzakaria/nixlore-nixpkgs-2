From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Sat, 05 Feb 2022 00:17:33 +0000
Message-ID: <157959.c1030456968@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030456968
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saying, since I was pinged, I won't be using the Nixpkgs-provided lilyterm since *anyway* I was heavily patching it already to remove features.

But the tip-most git revision *did* work with GTK3, albeit it fails at runtime due to other issues. I removed some misfeatures (to me) causing issues. You probably don't want to use [my fork](https://github.com/samueldr/lilyterm), but just in case ¯\\\_(ツ)\_/¯
