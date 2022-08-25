From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Do not compile binaries if all the requiredFeatures aren't enabled.
Date: Thu, 25 Aug 2022 21:48:02 +0000
Message-ID: <187975.c1227794123@nixpkgs.nixlore.dev>
In-Reply-To: <187975@nixpkgs.nixlore.dev>
References: <187975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187975#issuecomment-1227794123
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you do the next PR, please use `bin.requiredFeatures or []` to make this more concise :).
