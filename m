From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] activitywatch: init at 0.12.1
Date: Fri, 03 Feb 2023 19:36:49 +0000
Message-ID: <214085.c1416318225@nixpkgs.nixlore.dev>
In-Reply-To: <214085@nixpkgs.nixlore.dev>
References: <214085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214085#issuecomment-1416318225
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe this should be called `activitywatch-bin`? as there is some effort to create a compiled version in #97379

nixpkgs only appends `-bin` on some package's name whose package can't be built from source. nixpkgs tries to make stuff build from source where ever possible and then Hydra builds it and puts it on cache.nixos.org. That cache will then contain the built package with the binary executable.

So, if there is already a version compiled from source, then a `-bin` one would be unnescessary.
