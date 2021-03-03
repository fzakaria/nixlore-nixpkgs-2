From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin: introduce darwinArch, apply in {cc,bintools}-wrappers
Date: Wed, 03 Mar 2021 01:45:31 +0000
Message-ID: <114817.c789360979@nixpkgs.nixlore.dev>
In-Reply-To: <114817@nixpkgs.nixlore.dev>
References: <114817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114817#issuecomment-789360979
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it broke stdenv on `x86_64-darwin`:

I was so sure it had been tested as part of the `apple-silicon` branch. I'm building `staging` now to debug. I'm hoping it'll be fixed by the commit titled `darwin.bootstrap_cmds: use correct arch in "mig"`.
