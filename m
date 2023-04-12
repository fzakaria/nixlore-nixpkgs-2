From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.18.4 -> 0.19.1
Date: Wed, 12 Apr 2023 15:54:24 +0000
Message-ID: <224152.r1381627695@nixpkgs.nixlore.dev>
In-Reply-To: <224152@nixpkgs.nixlore.dev>
References: <224152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224152#pullrequestreview-1381627695
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If upstream ever adds lifecycle scripts (like `postinstall`) to `package.json`, you'll want `--ignore-scripts` on that `npm i` command in the updater. But given they only seem to use `npm` to download a small handful of deps and otherwise use CMake for everything, it doesn't seem like an actual concern here, though

Change looks good to me now. Thank you!

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
