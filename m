From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: 16.3.1 -> 16.3.2
Date: Mon, 12 Sep 2022 17:57:15 +0000
Message-ID: <189833.r1104597634@nixpkgs.nixlore.dev>
In-Reply-To: <189833@nixpkgs.nixlore.dev>
References: <189833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189833#pullrequestreview-1104597634
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I suggest setting `meta.broken = stdenv.isDarwin` so that ofborg won't complain about the failing build in the future.
