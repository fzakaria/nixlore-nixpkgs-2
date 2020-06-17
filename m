From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: init at 0.4.1
Date: Wed, 17 Jun 2020 17:45:16 +0000
Message-ID: <89070.c645522888@nixpkgs.nixlore.dev>
In-Reply-To: <89070@nixpkgs.nixlore.dev>
References: <89070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89070#issuecomment-645522888
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kalbasit sorry for not responding earlier.

No worries! Things can get busy at times, and it's completely understandable!

> The love part is having additional test which validate a package, the hate part is the amount of nix scaffolding needed to make it happen.

I get your point. I've had a bad experience with `protoc` and its plugins in the past. I want to make sure that updating the package does not just rely on the build passing but actually asserts that it works correctly. Nanopb itself does provide [tests](https://github.com/nanopb/nanopb/tree/master/tests), I'll explore that and see if I can swap out our tests in favor of those.
