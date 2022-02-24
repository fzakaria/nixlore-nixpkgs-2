From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: add python3Packages.wandb dependency
Date: Thu, 24 Feb 2022 22:38:36 +0000
Message-ID: <161725.c1050331564@nixpkgs.nixlore.dev>
In-Reply-To: <161725@nixpkgs.nixlore.dev>
References: <161725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161725#issuecomment-1050331564
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @ofborg failure on Linux seems to be due to `python3Packages.sanic` (which is a dependency of `wandb` failing to build. I'm looking into it.
