From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 00:01:20 +0000
Message-ID: <257733.c1894709445@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1894709445
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cool stuff! Just a bit of nits here and there.
> 
> I think it would be nice to have a small nixos test to verify that the module runs with a minimal config, but I'm not planning to block the PR if you don't wanna deal with that.

A minimal test have been added in the module so that it checks that the given port is listening after the start.
