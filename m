From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.aiohttp` build failure on x86_64-linux as of `b9e05544`
Date: Sat, 17 Jun 2023 17:02:32 +0000
Message-ID: <236552.c1595807571@nixpkgs.nixlore.dev>
In-Reply-To: <236552@nixpkgs.nixlore.dev>
References: <236552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236552#issuecomment-1595807571
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this since upgrading to 23.05. On all my build machine the behavior seems to be consistent: it fails when there are other active build jobs, but the test can pass when `aiohttp` is the only active build job at the time.
