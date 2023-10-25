From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `allowUnfreePredicate`s should compose with `or`
Date: Wed, 25 Oct 2023 18:55:55 +0000
Message-ID: <197325.c1779868723@nixpkgs.nixlore.dev>
In-Reply-To: <197325@nixpkgs.nixlore.dev>
References: <197325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197325#issuecomment-1779868723
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's an issue with the module, since you will need to set `nixpkgs.config` regardless to set `allowUnfreePredicate`. From the PR you linked, the assertion says:

> Your system configures nixpkgs with an externally created instance. `nixpkgs.config` options should be passed when creating the instance instead.
