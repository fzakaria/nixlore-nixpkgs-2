From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages.skia-python: init at 87.5
Date: Sun, 26 Nov 2023 04:28:45 +0000
Message-ID: <229279.c1826505060@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279#issuecomment-1826505060
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this PR after the recent update to aseprite which moved it to skia M102.

The latest official release of skia-python is still 87.5, so this now gives us M87 and M102 versions of skia. I see that skia-python upstream has been working on rebasing to a newer version, there is a beta release for M119. I will try and add that next, but I guess I would keep 87.5 for now while it's the most recent non-beta release.
