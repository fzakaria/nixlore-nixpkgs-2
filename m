From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.9.14 -> 1.10.5; refactor
Date: Thu, 24 Nov 2022 17:47:51 +0000
Message-ID: <202372.c1326735965@nixpkgs.nixlore.dev>
In-Reply-To: <202372@nixpkgs.nixlore.dev>
References: <202372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202372#issuecomment-1326735965
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @charles-dyfis-net so this commit in 1.10.5 doesn't help for supporting java 1.8 on Linux [freeplane/freeplane@3b4e83d](https://github.com/freeplane/freeplane/commit/3b4e83d9e4a8e8484f920367e86f1ccaafa984a3) ? well we could try overrideAttrs the jdk to 15.

Interesting. Indeed, that _did_ make the release, so I don't know why it didn't work. I might take a closer look over the weekend.
