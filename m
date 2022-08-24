From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mne-python: 1.0.3 -> 1.1.0
Date: Wed, 24 Aug 2022 15:46:07 +0000
Message-ID: <187587.r1084060638@nixpkgs.nixlore.dev>
In-Reply-To: <187587@nixpkgs.nixlore.dev>
References: <187587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187587#pullrequestreview-1084060638
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The package now depends on setuptools at runtime, and so `import mne` fails (this is #133032).
