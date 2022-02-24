From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: add python3Packages.wandb dependency
Date: Thu, 24 Feb 2022 22:53:43 +0000
Message-ID: <161725.r893094217@nixpkgs.nixlore.dev>
In-Reply-To: <161725@nixpkgs.nixlore.dev>
References: <161725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161725#pullrequestreview-893094217
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The mass rebuild is due to changes in `pkgs/development/python-modules/dnspython/default.nix`
Many python packages depend on this package. 

Do you need to change it for openai to work? If so: Please add the changes to dnspython in a seperate PR against staging.
