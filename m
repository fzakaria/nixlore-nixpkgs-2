From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: support for darwin
Date: Wed, 28 Jun 2023 01:13:25 +0000
Message-ID: <240092.c1610436370@nixpkgs.nixlore.dev>
In-Reply-To: <240092@nixpkgs.nixlore.dev>
References: <240092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240092#issuecomment-1610436370
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why craftos needs to build its own lua, could it not use Nixpkgs' lua?

It *could*, but iirc ComputerCraft's Lua has some quirks that are not compatible with standard Lua. I'll take a closer look at this when I have more time, probably later tonight or tomorrow :)

(Thanks for making this PR!)
