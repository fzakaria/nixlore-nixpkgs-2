From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Replace vscode-extensions.ms-vscode.Go with vscode-extensions.golang.Go
Date: Fri, 20 Nov 2020 19:02:40 +0000
Message-ID: <90615.r535701830@nixpkgs.nixlore.dev>
In-Reply-To: <90615@nixpkgs.nixlore.dev>
References: <90615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90615#pullrequestreview-535701830
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, eventually I would like to have something like vimPlugins, but that will probably be for a future date
```
https://github.com/NixOS/nixpkgs/pull/90615
1 package built:
vscode-extensions.golang.Go

$ nix-shell /home/jon/.cache/nixpkgs-review/pr-90615/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-90615]$ nix-build ./nixpkgs/ -A vscode-extensions.ms-vscode.Go
/nix/store/swc2zgk86cl60bd81xyqcgbqlr9qj371-vscode-extension-golang-Go-0.18.1
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
