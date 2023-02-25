From: "wesley800" <wesley800@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: modules using type = pkgs.formats.<foo> have odd type descriptions
Date: Sat, 25 Feb 2023 13:08:38 +0000
Message-ID: <199863.c1445117441@nixpkgs.nixlore.dev>
In-Reply-To: <199863@nixpkgs.nixlore.dev>
References: <199863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199863#issuecomment-1445117441
X-GitHub-Login: wesley800
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more specific, `services.adguardhome.settings` actually compiles to JSON rather than YAML, which adds to the confusion of the type annotation.
