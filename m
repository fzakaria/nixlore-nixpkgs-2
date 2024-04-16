From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcery: init at 1.15.0
Date: Tue, 16 Apr 2024 19:49:26 +0000
Message-ID: <244908.c2059815244@nixpkgs.nixlore.dev>
In-Reply-To: <244908@nixpkgs.nixlore.dev>
References: <244908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244908#issuecomment-2059815244
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if `downloadPage` should be set to what I set it to currently, because you'd probably download it using `pip` or from the `vscode` extension store.

Having this meta information is important to ease upkeep. For example, a maintainer can just click the link to see current situation of package in pypi/vscode marketplace, etc. There are other uses for it. Like the bot will add this information to PR opened. And it can provide meaningful information to anyone looking into the package. In general, we should add it. I don't see a reason to not add it.
