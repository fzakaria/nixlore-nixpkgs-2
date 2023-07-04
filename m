From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidfuzz: 1.5.0 -> 1.6.0
Date: Tue, 04 Jul 2023 10:58:37 +0000
Message-ID: <137296.c1620029339@nixpkgs.nixlore.dev>
In-Reply-To: <137296@nixpkgs.nixlore.dev>
References: <137296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137296#issuecomment-1620029339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because it makes `poetry` depends on `numpy` which is quite heavy.

poetry is not touched in this PR.

We could move numpy to an optiona-dependency though https://github.com/maxbachmann/RapidFuzz/blob/a43deeb823e0575eda22a1d7641e62c41170b016/setup.py#L19
