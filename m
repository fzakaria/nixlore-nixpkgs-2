From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 20 Mar 2023 05:16:42 +0000
Message-ID: <221075.c1475638156@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1475638156
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would adding a line in the docs saying you can explicitly opt-out with `services.greetd.enable = false` help?

Now that the default config is generated for greetd, and any newcomer to Nix should be reading the source code for modules, I think such instruction is unnecessary.

But I only say this because the scope of the module has shifted slightly, as it now provides a default configuration for `default_session`.

All looks good to me, this PR is ready for merge.
