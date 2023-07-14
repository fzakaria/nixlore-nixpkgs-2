From: "Enter-tainer" <Enter-tainer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mgt19937.typst-preview: 0.6.0 -> 0.6.1
Date: Fri, 14 Jul 2023 00:41:57 +0000
Message-ID: <243232.c1635095335@nixpkgs.nixlore.dev>
In-Reply-To: <243232@nixpkgs.nixlore.dev>
References: <243232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243232#issuecomment-1635095335
X-GitHub-Login: Enter-tainer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some background info: typst-ws's code was initially copied for typst cli. So there are some subcommand like `typst-ws fonts`. It isn't useful and should get removed. See https://github.com/Enter-tainer/typst-preview-vscode/blob/main/src/main.rs#L81 . All commands other than `watch` would panic. The only valid use of `typst-ws` is to launch it from the vscode extension like `typst-ws watch [path here]`. See https://github.com/Enter-tainer/typst-preview-vscode/blob/main/addons/vscode/src/extension.ts#L338 for details.
