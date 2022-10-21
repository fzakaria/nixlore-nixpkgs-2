From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 11:40:52 +0000
Message-ID: <196994.c1286844615@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1286844615
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as seen above `substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file` the `dev` version should probably be removed.

Also the final link should not be `libreoffice` but the `/nix/store` path
