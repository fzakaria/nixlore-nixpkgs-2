From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: 6.0.3 -> 6.1
Date: Sat, 05 Mar 2022 02:22:46 +0000
Message-ID: <162388.r900864768@nixpkgs.nixlore.dev>
In-Reply-To: <162388@nixpkgs.nixlore.dev>
References: <162388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162388#pullrequestreview-900864768
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good to me.

I'm not sure of why the build of the test package is reported as failing on
x86_64-linux. The logs indicate that no test has failed:
https://github.com/NixOS/nixpkgs/pull/162388/checks?check_run_id=5427046884

For aarch64-linux, the build of the main package is failing for the Rust part.
IIRC, Mercurial does not officially support that particular architecture.
However, Mercurial can still be packaged in pure Python. We should probably do
that for that system type.

Reviewed-by: pacien <pacien@users.noreply.github.com>
