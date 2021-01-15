From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 20:53:00 +0000
Message-ID: <109461.c761191877@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761191877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> many maintainers push directly to master.

I don't know from where you take that number but I just checked the last 4 pages of commits on master and I think almost all of them went through PRs if not all.

You don't need to agree with my formatting changes but I think we need to at least agree on that pushing to master is not a great thing to do. If you need your changes right now you should probably track a fork instead.

> I would appreciate it if people would stop bikesheeding about almost everything lately.

To maybe clarify this a bit: Lately I have the feeling that even about real changes people try to talk a bit more than usually.

> If you care really strongly about highly uniform formatting in a codebase that already has a lot of micro‐level variation about such things then I’d suggest trying to improve nixpkgs-fmt to the point that it could be adopted as an automatically‐enforced standard.

There is one thing I really would like to change in there which is that it shouldn't auto put everything in one line or one column but I have no clue about rust, ast or formatters and with my current time spend on reviewing and merging a lot I won't find the time to learn rust and fix that.
