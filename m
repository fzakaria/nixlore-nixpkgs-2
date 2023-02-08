From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm*-ce: wrap native-image to pass -H:CLibraryPath, misc improvements
Date: Wed, 08 Feb 2023 15:06:02 +0000
Message-ID: <215093.r1289370404@nixpkgs.nixlore.dev>
In-Reply-To: <215093@nixpkgs.nixlore.dev>
References: <215093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215093#pullrequestreview-1289370404
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I won't claim to understand everything you did but I can confirm that it not only shows a smaller closure again (while referencing the non-lib graalvm11 output), but bb (babashka) still starts and interprets a few basic test expressions inside a generated container image (thus making anything outside those hundred-something MB inaccessible altogether for bb).
👍🏻

Reviewed-by: hxtmdev <hxtmdev@users.noreply.github.com>
