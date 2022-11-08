From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b2sum: unstable-2018-06-11 -> 20190724
Date: Tue, 08 Nov 2022 12:45:08 +0000
Message-ID: <198456.c1307159652@nixpkgs.nixlore.dev>
In-Reply-To: <198456@nixpkgs.nixlore.dev>
References: <198456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198456#issuecomment-1307159652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres there is no real advantage of using finalAttrs over rec. Overlays completely overwrite src most of the time anyway. But it is still pretty new, most likely has some weird edge cases and performance bad when nested. I would highly prefer if we don't use it villy nilly in some packages.

Also from a reviewer perspective it is unnecessary to suggest it here.
