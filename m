From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: build with yarn2nix
Date: Tue, 07 Sep 2021 22:26:15 +0000
Message-ID: <136794.c914667748@nixpkgs.nixlore.dev>
In-Reply-To: <136794@nixpkgs.nixlore.dev>
References: <136794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136794#issuecomment-914667748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good, thank you!

Not at all, as this adds 7k lines to nixpkgs!
You should instead use a custom `package.json` that removes the optional dependency.
