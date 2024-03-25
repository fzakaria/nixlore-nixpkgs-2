From: "hallettj" <hallettj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Mon, 25 Mar 2024 03:07:49 +0000
Message-ID: <231513.c2017130268@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-2017130268
X-GitHub-Login: hallettj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It case it's helpful for anyone, I made a fork of `pnpm-export-lock` with a bunch of updates to get it into shape for converting the latest `pnpm-lock.yaml` format to `yarn.lock`. (I haven't done much testing on updates for generating `package-lock.json` outputs.) https://github.com/hallettj/pnpm-lock-export
