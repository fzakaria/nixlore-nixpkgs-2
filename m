From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graalvm-{8,11}-ce: reduce closure sizes on Linux for packages that builds on it
Date: Sat, 02 Oct 2021 15:06:37 +0000
Message-ID: <140287.r769502273@nixpkgs.nixlore.dev>
In-Reply-To: <140287@nixpkgs.nixlore.dev>
References: <140287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140287#pullrequestreview-769502273
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see the closure reductions on each commit. But they're all very significant (from around 2GB to 70~120MB).
