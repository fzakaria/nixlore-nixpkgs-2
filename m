From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.05] matrix-synapse: 1.39.0 -> 1.40.0
Date: Tue, 17 Aug 2021 00:23:50 +0000
Message-ID: <134344.c899903000@nixpkgs.nixlore.dev>
In-Reply-To: <134344@nixpkgs.nixlore.dev>
References: <134344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134344#issuecomment-899903000
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134344` at 268946d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/matrix-synapse/default.nix:23:5:
```
   |
23 |     ./0001-setup-add-homeserver-as-console-script.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 134344` at 268946d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/matrix-synapse/default.nix:23:5:
```
   |
23 |     ./0001-setup-add-homeserver-as-console-script.patch
   |     ^
```
