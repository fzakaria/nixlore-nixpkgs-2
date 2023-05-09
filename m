From: "CosmicHorrorDev" <CosmicHorrorDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inlyne: 0.2.1 -> 0.3.1
Date: Tue, 09 May 2023 04:57:55 +0000
Message-ID: <230685.c1539405710@nixpkgs.nixlore.dev>
In-Reply-To: <230685@nixpkgs.nixlore.dev>
References: <230685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230685#issuecomment-1539405710
X-GitHub-Login: CosmicHorrorDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging `inlyne` (among many other things)!

I just wanted to let you know that there is now support for generating shell completions (CI is ignoring it for `aarch64-apple` atm because invoking the executable for it errors on a bad CPU type for some reason)

https://github.com/trimental/inlyne/blob/f372ffd38bc6612be525178ef6ed1841c2c353a6/.github/workflows/release.yml#L72-L76

Currently it's done by invoking the executable, but this will likely be moved to something like [`cargo-xtask`](https://github.com/matklad/cargo-xtask) in the future
