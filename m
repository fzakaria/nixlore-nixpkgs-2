From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] matrix-synapse: 1.40.0 -> 1.41.0
Date: Wed, 25 Aug 2021 03:13:50 +0000
Message-ID: <135595.c905147590@nixpkgs.nixlore.dev>
In-Reply-To: <135595@nixpkgs.nixlore.dev>
References: <135595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135595#issuecomment-905147590
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135595` at 7da0e257 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/matrix-synapse/default.nix:35:5:
```
   |
35 |     ./0001-setup-add-homeserver-as-console-script.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 135595` at 7da0e257 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/matrix-synapse/default.nix:35:5:
```
   |
35 |     ./0001-setup-add-homeserver-as-console-script.patch
   |     ^
```
