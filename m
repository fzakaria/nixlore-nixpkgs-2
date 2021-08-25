From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.15.1 -> 2.16
Date: Wed, 25 Aug 2021 22:52:00 +0000
Message-ID: <135710.c905927900@nixpkgs.nixlore.dev>
In-Reply-To: <135710@nixpkgs.nixlore.dev>
References: <135710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135710#issuecomment-905927900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update to use embedded version of sqlite, as fossil 2.16 requires a
deserialize feature missing in current nixpkgs master. Using the
embedded sqlite fixes this issue now and should prevent future
recurrence.

NixOS is a distribution and using vendored libraries is far from ideal. Can't we build a custom sqlite with that feature enabled?
