From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2,gtk3: rename derivation name
Date: Mon, 14 Aug 2023 06:21:32 +0000
Message-ID: <246248.c1676744888@nixpkgs.nixlore.dev>
In-Reply-To: <246248@nixpkgs.nixlore.dev>
References: <246248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246248#issuecomment-1676744888
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course there are people using `gtk3.name` to get this path `/nix/store/jf8y3nz89k3hxj3r4mvlp6mccsj8hdc2-gtk+3-3.24.38/share/gsettings-schemas/gtk+3-3.24.38`

Those will have to be changed to `glib.getSchemaDataDirPath gtk3`
