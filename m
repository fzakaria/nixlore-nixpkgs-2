From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bililiverecorder: init at 2.6.3
Date: Mon, 28 Aug 2023 15:46:15 +0000
Message-ID: <250557.c1695927849@nixpkgs.nixlore.dev>
In-Reply-To: <250557@nixpkgs.nixlore.dev>
References: <250557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250557#issuecomment-1695927849
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > And this library needs a full git history to get some build information
> 
> Did you try adding `leaveDotGit = true` to `fetchFromGitHub`?

Yes. But It didn't work. It seems to require a lot of git information to build the code. See this: https://gitversion.net/docs/reference/variables
