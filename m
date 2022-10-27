From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jnoortheen.nix-ide: 0.1.23 -> 0.2.1
Date: Thu, 27 Oct 2022 10:18:46 +0000
Message-ID: <198007.c1293308742@nixpkgs.nixlore.dev>
In-Reply-To: <198007@nixpkgs.nixlore.dev>
References: <198007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198007#issuecomment-1293308742
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix-shell -p "(vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [ jnoortheen.nix-ide ]; })" -I nixpkgs=.
```

(`nixpkgs=.` assumes that you are in your local nixpkgs directory, if you are not, replace the period with its absolute path)
