From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: 1.1.0 -> 1.2.0
Date: Wed, 18 Nov 2020 03:32:52 +0000
Message-ID: <104117.c729365681@nixpkgs.nixlore.dev>
In-Reply-To: <104117@nixpkgs.nixlore.dev>
References: <104117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104117#issuecomment-729365681
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right I pulled after testing, it's not working anymore :confused:. I can force push the changes that were originally working, but then it will fail again once we merge to master.

Based on 2deeb58f49480f468adca6b08291322de4dbce6b, the python37 & python38 packages sucesfully build:
- /nix/store/5hkggci2rv3xbkjrsnban5j9apj379f3-python3.7-debugpy-1.2.0
- /nix/store/0cs28avp6riwin82qxwi8c3vykm23kal-python3.8-debugpy-1.2.0

I will try bisecting the cause.
