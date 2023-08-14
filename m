From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2,gtk3: rename derivation name
Date: Mon, 14 Aug 2023 06:24:50 +0000
Message-ID: <246248.c1676748013@nixpkgs.nixlore.dev>
In-Reply-To: <246248@nixpkgs.nixlore.dev>
References: <246248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246248#issuecomment-1676748013
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvm `glib.getSchemaDataDirPath gtk3` won't work, it uses the name.

```
nix-repl> glib.getSchemaDataDirPath gtk3
"/nix/store/0a4brh0c0ms6mg5q9ymshc43iblkcsfb-gtk3-3.24.38/share/gsettings-schemas/gtk3-3.24.38"
```
