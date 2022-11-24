From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use enableFeature instead of "inlining" it
Date: Thu, 24 Nov 2022 19:36:16 +0000
Message-ID: <202629.c1326795352@nixpkgs.nixlore.dev>
In-Reply-To: <202629@nixpkgs.nixlore.dev>
References: <202629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202629#issuecomment-1326795352
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The attribute for this file is `buildMozillaMach`.

Please use `buildMozillaMach:` instead of `firefox/common.nix:`.
