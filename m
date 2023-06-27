From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowblade: 2.8.0.3 -> 2.10.0.2
Date: Tue, 27 Jun 2023 06:58:49 +0000
Message-ID: <240050.r1500074278@nixpkgs.nixlore.dev>
In-Reply-To: <240050@nixpkgs.nixlore.dev>
References: <240050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240050#pullrequestreview-1500074278
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should not be merged as is. It builds fine but won't run. This requires the Python `mlt` library in version 7. `mlt` seems to have been packaged twice, once for qt5 which is already version 7, and once without qt (where the Python library also comes from) which is still version 6.
