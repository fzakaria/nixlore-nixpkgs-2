From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: allow json includes with kea syntax
Date: Sun, 17 Sep 2023 20:12:46 +0000
Message-ID: <255742.c1722558193@nixpkgs.nixlore.dev>
In-Reply-To: <255742@nixpkgs.nixlore.dev>
References: <255742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255742#issuecomment-1722558193
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we were to accept this, there needs to be a nixos test demoing how it looks and that it works.

https://github.com/NixOS/nixpkgs/pull/163658 added the escape hatch to use an external config file, where an external config generator could be used.

That being said, I can't say I'm a fan of Kea's custom JSON and Knot's custom YAML.
