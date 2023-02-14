From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gdtoolkit: Use lark_0_8_0 (split from python3Packages.lark) and enable tests
Date: Tue, 14 Feb 2023 17:49:14 +0000
Message-ID: <216329.r1298105969@nixpkgs.nixlore.dev>
In-Reply-To: <216329@nixpkgs.nixlore.dev>
References: <216329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216329#pullrequestreview-1298105969
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Multiple versions of the same runtime package are not allowed in the Python packages set. I see it was already the case before, that was not OK either. We need to choose *one* version.
