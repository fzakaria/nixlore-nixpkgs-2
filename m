From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 17:54:40 +0000
Message-ID: <216246.c1462506695@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462506695
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know enough about the hacks and other things this derivation is doing to make that switch. For example, the `update.sh` script combines `dependencies` and `devDependencies` for some reason. Even if I did, it would probably be worth a separate PR.

I'll push a normal update in a few hours once the update script finishes.
