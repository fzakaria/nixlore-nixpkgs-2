From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Wed, 07 Jun 2023 21:55:53 +0000
Message-ID: <236407.c1581560083@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#issuecomment-1581560083
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it also your goal to build this so that evcxr uses nix to bundle its crate dependencies and avoids calls to the network?

Yep! I want it to be fully reproducible and Nix-managed. The user shouldn't experience any latency from Evcxr downloading from the network, and nothing should get put in `~/.cargo`.

If you don't mind, I'd like to finish figuring out this network issue first and then address your feedback about code organization.
