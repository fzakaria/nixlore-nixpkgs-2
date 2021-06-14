From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: remove ruby from rustPlatform
Date: Mon, 14 Jun 2021 10:42:35 +0000
Message-ID: <126725.c860585517@nixpkgs.nixlore.dev>
In-Reply-To: <126725@nixpkgs.nixlore.dev>
References: <126725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126725#issuecomment-860585517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between git and gitMinimal is that the manuals, python and pcre2 support are not included. This removes the need ruby from the uutilsStdenv which saves me quite a bit of time while testing. Most other fetchers/builders use gitMinimal too so I think it should be save to swap them.
