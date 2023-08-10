From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.numba: report a valid version
Date: Thu, 10 Aug 2023 12:13:06 +0000
Message-ID: <248316.c1673102976@nixpkgs.nixlore.dev>
In-Reply-To: <248316@nixpkgs.nixlore.dev>
References: <248316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248316#issuecomment-1673102976
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current patch seems to leave `numba.__version__` at `0+unknown`.
Would you please add another patch?
https://github.com/numba/numba/blob/46059957ad416e68476d1e5f32ccd59f7d5df2bb/numba/_version.py#L639
Since python310Packages.awkward looks at this variable, it cannot determine the numba version.
