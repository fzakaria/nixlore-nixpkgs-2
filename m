From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vyxal: init at 3.4.9
Date: Sat, 30 Mar 2024 23:23:17 +0000
Message-ID: <257860.c2028493709@nixpkgs.nixlore.dev>
In-Reply-To: <257860@nixpkgs.nixlore.dev>
References: <257860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257860#issuecomment-2028493709
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so this has been sitting here for a while, because I didn't know what to do about the fact that an `mill` update will break the package, but I finally realized the "best" course of action here: just lock the `mill` version.
To achieve this I first needed to add a commit to the `mill` package, allowing us to override the version properly.
