From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rabbitmq-server doesn't build on x86_64-darwin
Date: Mon, 25 Apr 2022 11:02:04 +0000
Message-ID: <169956.c1108420687@nixpkgs.nixlore.dev>
In-Reply-To: <169956@nixpkgs.nixlore.dev>
References: <169956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169956#issuecomment-1108420687
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it surprise you that Hydra was green on this job recently? At least this is how I read it: https://hydra.nixos.org/build/174137098

If that's a question for me, then no, not at all. The suspected failure is x86_64-darwin erlang running under Rosetta 2, but the machine that built rabbitmq-server (`f402c2c2`) is native x86_64-darwin. (Slight assumption on my part, based on the hydra machine status page showing it only supporting x86_64-darwin, and having a different naming scheme to the aarch64-darwin machines).
