From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cherry-pick netaddr-0.8.0 upgrade on release-20.09
Date: Mon, 19 Oct 2020 08:30:24 +0000
Message-ID: <100988.c711841219@nixpkgs.nixlore.dev>
In-Reply-To: <100988@nixpkgs.nixlore.dev>
References: <100988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100988#issuecomment-711841219
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 100988`  succeeded except for failed builds of `pythonPackages.WSME` which are unrelated to the `netaddr` upgrade. Those failures can be fixed by cherry-picking 143289ad5ba74c60e576534d0c760493f4497608 to `release-20.09`.
