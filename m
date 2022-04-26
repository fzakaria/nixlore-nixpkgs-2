From: "icyphox" <icyphox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.coq_nvim needs aditional handling
Date: Tue, 26 Apr 2022 09:41:47 +0000
Message-ID: <168928.c1109581739@nixpkgs.nixlore.dev>
In-Reply-To: <168928@nixpkgs.nixlore.dev>
References: <168928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168928#issuecomment-1109581739
X-GitHub-Login: icyphox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, setting the `g.coq_settings.xdg` option to `true` solves this problem (it doesn't try to install deps to the nix store).
