From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Woodpecker CI does not work correctly out of the box
Date: Thu, 17 Aug 2023 23:29:28 +0000
Message-ID: <249602.c1683109227@nixpkgs.nixlore.dev>
In-Reply-To: <249602@nixpkgs.nixlore.dev>
References: <249602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249602#issuecomment-1683109227
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> daemon needs a configuration file

you revere to the agent ... it only has to be writable on first agent run, as it saves the ID the server assign to an agent,
you can change the location with `WOODPECKER_AGENT_CONFIG_FILE` env var or `--agent-config` command argument
