From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] matrix-synapse: 1.41.0 -> 1.41.1
Date: Tue, 31 Aug 2021 15:34:32 +0000
Message-ID: <136298.c909347966@nixpkgs.nixlore.dev>
In-Reply-To: <136298@nixpkgs.nixlore.dev>
References: <136298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136298#issuecomment-909347966
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136298` at 5b68d15c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 136298` at 5b68d15c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
