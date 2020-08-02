From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Sun, 02 Aug 2020 13:16:06 +0000
Message-ID: <94291.r459648468@nixpkgs.nixlore.dev>
In-Reply-To: <94291@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#pullrequestreview-459648468
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How many options are listed here: https://docs.gitea.io/en-us/config-cheat-sheet/? 100? More? Should we add them all eventually?

If a nixos option isn't mandatory and doesn't do anything other than add a line to a configuration file there isn't much value in it. See https://github.com/NixOS/rfcs/pull/42 for details discussing the cons to including every configuration option possible.
