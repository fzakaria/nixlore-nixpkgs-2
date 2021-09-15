From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Wed, 15 Sep 2021 21:05:13 +0000
Message-ID: <136340.c920375128@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-920375128
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, `Unstable` in the package name means that the version can refer to the latest revision at the time of updating. I don't see why ZFS should be special in this case. To me it sounds like you want a newer version of ZFS that isn't the newest revision available.

We could add a `zfsNewest` attribute, how is that? (You could also call it `zfsNewer`, since it technically isn't the *newest* revision).
