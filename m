From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono: 6.12.0.122 -> 6.12.0.158
Date: Thu, 02 Dec 2021 03:08:51 +0000
Message-ID: <143110.c984251253@nixpkgs.nixlore.dev>
In-Reply-To: <143110@nixpkgs.nixlore.dev>
References: <143110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143110#issuecomment-984251253
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Mono project hasn't officially released any versions past 6.12.0.122: https://www.mono-project.com/docs/about-mono/releases/
And thus there is no source tarball: https://download.mono-project.com/sources/mono/

My application requires Mono >= 6.12.0.151, so I had to [build Mono out of the repo](https://github.com/TASEmulators/BizHawk/blob/655038f68e9808b296becb29a9a9dd4af398dca6/Dist/mono-6.12.0.151.nix). It works, but is not reproducible, [here's a diff](https://gist.github.com/YoshiRulz/83f74ddc7f656f2eedbbeb912c409231).
