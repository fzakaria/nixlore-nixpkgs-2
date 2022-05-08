From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: libGL doesn't have to be a propagatedBuildInputs
Date: Sun, 08 May 2022 17:05:27 +0000
Message-ID: <172074.c1120453580@nixpkgs.nixlore.dev>
In-Reply-To: <172074@nixpkgs.nixlore.dev>
References: <172074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172074#issuecomment-1120453580
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it even need to be in `buildInputs`? People sometimes add stuff to inputs, thinking it is required for dependencies, even when the project only depends on it via a hardcoded path.

the build fails with GL not found when its not in buildInputs
