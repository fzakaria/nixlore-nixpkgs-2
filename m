From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 14 Apr 2023 11:39:57 +0000
Message-ID: <212795.r1385293935@nixpkgs.nixlore.dev>
In-Reply-To: <212795@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#pullrequestreview-1385293935
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Either the hook needs to be in `python/hooks`, and it can depend on a python package but not on any rust/cargo, or it needs to be in `rust/hooks`, and it can depend on a rust/cargo version but not on a python package.
