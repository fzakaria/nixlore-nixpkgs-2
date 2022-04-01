From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Fri, 01 Apr 2022 06:51:09 +0000
Message-ID: <166601.c1085499060@nixpkgs.nixlore.dev>
In-Reply-To: <166601@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#issuecomment-1085499060
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add support for supplying arbitrary string configuration to the `[storage]` section for Tahoe-LAFS nodes.

Is there a compelling reason to do this instead of making the entire file configurable as nix attributes -> ini as mentioned?
