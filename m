From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustc broken on musl
Date: Fri, 01 Jul 2022 10:50:53 +0000
Message-ID: <179242.c1172214336@nixpkgs.nixlore.dev>
In-Reply-To: <179242@nixpkgs.nixlore.dev>
References: <179242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179242#issuecomment-1172214336
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~Not easily AIUI — it's been [tried before](https://github.com/NixOS/nixpkgs/pull/141972).~ Actually, that never integrated the patches. But still it would be a big task, and doesn't mean we shouldn't mark it broken in the mean time to make it easier to debug build failures.

The commit linked in the final comment integrates the patches:
https://github.com/yu-re-ka/nixpkgs/commit/c3ff9944c85d4e6fb88acda60cf1500ae3be4ba5
But it's messy.
