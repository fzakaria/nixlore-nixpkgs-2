From: "meskill" <meskill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb: remove custom lldb
Date: Sat, 07 Oct 2023 20:19:37 +0000
Message-ID: <246652.rc1349570028@nixpkgs.nixlore.dev>
In-Reply-To: <246652.patch.daaa8666869a@nixpkgs.nixlore.dev>
References: <246652@nixpkgs.nixlore.dev> <246652.patch.daaa8666869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246652#discussion_r1349570028
X-GitHub-Login: meskill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh

`default.nix` still points out to `update.sh` in `passthru`
