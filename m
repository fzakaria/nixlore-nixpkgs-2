From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3packages.pyotgw: unstable-2021-03-25
Date: Fri, 23 Apr 2021 00:03:28 +0000
Message-ID: <120278.c825276978@nixpkgs.nixlore.dev>
In-Reply-To: <120278@nixpkgs.nixlore.dev>
References: <120278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120278#issuecomment-825276978
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase on top of #120281, which will fix this occasion. I'm still looking into the mentioned slackclient issue.

on v2.5.0 https://github.com/slackapi/python-slack-sdk/blob/0c46f6a5be6b0412b1b97dae672e2e328c684875/setup.py#L102

on v2.9.3 https://github.com/slackapi/python-slack-sdk/blob/v2.9.3/setup.py#L217

however our pname is called `python-slackclient`.

Then in v3.0.0a5 renamed to `slack_sdk`.
https://github.com/slackapi/python-slack-sdk/commit/cddf541fce68606483f53f318ed6fe91c1445cea

Also fixed in #120281.
