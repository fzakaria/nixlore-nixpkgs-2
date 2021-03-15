From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-03-01 -> 2021-03-15
Date: Mon, 15 Mar 2021 18:55:32 +0000
Message-ID: <116452.c799670867@nixpkgs.nixlore.dev>
In-Reply-To: <116452@nixpkgs.nixlore.dev>
References: <116452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116452#issuecomment-799670867
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116452` at a88aa04c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- iosevka
- lumo

  6 packages built successfully:

- parity-ui <https://gist.github.com/7419096f698b5ecff689bbd665f0f4eb>
- rust-analyzer
- rust-analyzer-unwrapped <https://gist.github.com/6035b76346c3cda70df9f134507021e5>
- teleprompter <https://gist.github.com/16715d40fdcfd01c917c842177b132d6>
- vscode-extensions.matklad.rust-analyzer <https://gist.github.com/a642a7950d615b8dd56380ef67c5c47f>
- vscode-extensions.vadimcn.vscode-lldb <https://gist.github.com/9c8fa589c2d29a406f47b44e2ca01dff>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/rust/rust-analyzer/generic.nix:46:15:
```
   |
46 |   patches = [ ./rust_1_49.patch ];
   |               ^
```
