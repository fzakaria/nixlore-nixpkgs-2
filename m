From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint.python.pkgs.costestimate: 3.3.0 -> 3.4.0
Date: Tue, 21 Dec 2021 13:50:41 +0000
Message-ID: <150662.c998795525@nixpkgs.nixlore.dev>
In-Reply-To: <150662@nixpkgs.nixlore.dev>
References: <150662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150662#issuecomment-998795525
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you test this?

> octoprint.plugins.costestimation

That's not a valid attribute exposed by the octoprint package.

Furthermore octoprint currently pins click 7, because it's development is rather slow, so we get
```
ERROR: Could not find a version that satisfies the requirement click<9.0,>=8.0 (from celery) (from versions: none)
ERROR: No matching distribution found for click<9.0,>=8.0
error: builder for '/nix/store/ly64116lw25h8n30zxdjn1pr4vifghj7-python3.9-celery-5.2.1.drv' failed with exit code 1;
```
So I wonder how you got this to build on aarch64-linux, as you claimed. Can you enlighten me?
