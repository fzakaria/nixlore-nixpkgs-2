From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 9.4.2 -> 10.1.17
Date: Mon, 11 Sep 2023 12:30:49 +0000
Message-ID: <254462.c1713784580@nixpkgs.nixlore.dev>
In-Reply-To: <254462@nixpkgs.nixlore.dev>
References: <254462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254462#issuecomment-1713784580
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package does not build on `aarch64-darwin` with your PR. Here are the [build logs](https://gist.github.com/ehllie/4190be13da46199ba39c93846935a62a). It's basically the same errors I encountered when originally trying to repackage it. I discussed how it could be fixed with @lilyinstarlight on the unofficial discord server. This is the [start of the discussion](https://discord.com/channels/568306982717751326/797348145805393940/1102999509216264193) if you feel like looking into what we were discussing there. Otherwise the package can be left as failing on that system.
