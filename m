From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootstrap-tools: disable iconv for the `hello` test
Date: Fri, 18 Feb 2022 05:17:29 +0000
Message-ID: <158517.c1043912998@nixpkgs.nixlore.dev>
In-Reply-To: <158517@nixpkgs.nixlore.dev>
References: <158517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158517#issuecomment-1043912998
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sure @thefloweringash knows what TODO is left here

IIRC, when this was added there were few (or no?) aarch64-darwin builders on hydra, and the support for the platform in nixpkgs was still young. I don't think there's any technical reason that aarch64-darwin needs to be special, it's more a question of if aarch64-darwin on hydra and nixpkgs is considered mature enough to be self hosting.
