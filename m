From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add package field for the Grocy web-app NixOS module
Date: Wed, 06 Sep 2023 20:26:12 +0000
Message-ID: <253374.c1709054836@nixpkgs.nixlore.dev>
In-Reply-To: <253374@nixpkgs.nixlore.dev>
References: <253374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253374#issuecomment-1709054836
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that this attribute really should be added. A package option has its place with e.g. minecraft-server, where there are quite a few different servers (papermc, bukkit, etc) which are exchangeable. In this case I think you should do it either by using overlays, or just replacing the module with the unstable one, that should also run 4.0.0.
See the documentation: https://nixos.org/manual/nixos/stable/#sec-replace-modules
I also think that would be the best way for jellyfin as well
