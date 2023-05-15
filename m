From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transparent import of json and toml files
Date: Mon, 15 May 2023 08:30:57 +0000
Message-ID: <231885.c1547419129@nixpkgs.nixlore.dev>
In-Reply-To: <231885@nixpkgs.nixlore.dev>
References: <231885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231885#issuecomment-1547419129
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there's a tiny precedent here: `import /nix/store/${whatever}.drv` will load the corresponding `drv` file rather than trying to interpret it as Nix core.
