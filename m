From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Tue, 05 Jul 2022 09:21:36 +0000
Message-ID: <175875.c1174828674@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1174828674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the heck I even need twisted, no clue:

You should see the dependency chain down below which other builds failed. It is probably a checkInput somewhere.



> That is the reason why `pyopenssl` was marked as broken in `aarch64-darwin`. It should be fixed with upstream work.
> Also check this PR: #172117

👍🏼
