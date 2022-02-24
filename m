From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: add python3Packages.wandb dependency
Date: Thu, 24 Feb 2022 23:16:04 +0000
Message-ID: <161725.c1050353799@nixpkgs.nixlore.dev>
In-Reply-To: <161725@nixpkgs.nixlore.dev>
References: <161725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161725#issuecomment-1050353799
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you need to change it for openai to work? If so: Please add the changes to dnspython in a seperate PR against staging.

@gador, `dnspython` is a dependency of `wandb`. `wandb` isn't required for `openai` to build, but some functionality of the executable isn't available without it, so I'd like to add it.

Just to confirm, you'd like me to make a new PR with the changes to `dnspython`, that targets `staging`, then come back to this PR with that change removed once the new PR lands?
