From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos: added navidrome service
Date: Wed, 24 Jun 2020 21:23:05 +0000
Message-ID: <91366.r437016519@nixpkgs.nixlore.dev>
In-Reply-To: <91366@nixpkgs.nixlore.dev>
References: <91366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91366#pullrequestreview-437016519
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A number of these options seem like they wouldn't often be used. There is a [configuration file format](https://www.navidrome.org/docs/usage/configuration-options/) (`toml`) as well. Maybe you could create a `settings` option to represent the configuration file which could replace a few of the options you have included in this module. See https://github.com/NixOS/rfcs/pull/42 for rationale and some linked examples if you're interested.

If you're interested and need a hand ping me :+1:
