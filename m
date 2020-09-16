From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sslyze: Update dependencies
Date: Wed, 16 Sep 2020 19:11:25 +0000
Message-ID: <98121.r489945055@nixpkgs.nixlore.dev>
In-Reply-To: <98121@nixpkgs.nixlore.dev>
References: <98121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98121#pullrequestreview-489945055
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No, this is still not possible. Libraries simply cannot use a different version of another library, because that can lead to conflicts.
Upstream needs to fix support. Until then it is simply broken in Nixpkgs.
