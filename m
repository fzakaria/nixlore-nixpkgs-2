From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Mon, 28 Aug 2023 17:37:01 +0000
Message-ID: <250885.c1696083497@nixpkgs.nixlore.dev>
In-Reply-To: <250885@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#issuecomment-1696083497
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now updated this to ensure the tool is always available pre-built on the `nixos-unstable` and `nixos-XX.YY` channels (instead of just the `nixpkgs-unstable` channel), which will allow CI for PR's on all development branches `master` and `release-XX.YY` to use the _corresponding_ pre-built tooling from the channels.
