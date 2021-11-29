From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: 1.4.0 -> 1.6.2
Date: Mon, 29 Nov 2021 22:21:36 +0000
Message-ID: <147665.c982077528@nixpkgs.nixlore.dev>
In-Reply-To: <147665@nixpkgs.nixlore.dev>
References: <147665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147665#issuecomment-982077528
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libunwind's API almost did not change. I would be very surprised if this update breaks anything. My suspiction is that most build failures are not directly related to this PR.

Core libraries of different versions are a bit hard to mix and match if they can end up in a final binary of both versions.
