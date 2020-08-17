From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mesos: 1.4.1 -> 1.10.0
Date: Mon, 17 Aug 2020 20:05:49 +0000
Message-ID: <95631.c675085661@nixpkgs.nixlore.dev>
In-Reply-To: <95631@nixpkgs.nixlore.dev>
References: <95631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95631#issuecomment-675085661
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesos, chronos and marathon have been removed in https://github.com/NixOS/nixpkgs/pull/95507, so this PR needs to be rebased onto master. Please also update the maintainers attribute to reflect the current situation, and re-introduce the tests (in python) while doing so.
