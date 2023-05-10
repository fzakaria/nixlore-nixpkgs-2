From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/rosetta: configure nix build sandbox to use rosetta
Date: Wed, 10 May 2023 19:36:38 +0000
Message-ID: <231140.c1542704639@nixpkgs.nixlore.dev>
In-Reply-To: <231140@nixpkgs.nixlore.dev>
References: <231140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231140#issuecomment-1542704639
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running a NixOS VM through `virtualisation.framework` Rosetta is available inside the VM through a `binfmt` handler. This makes that available in the nix build sandbox
