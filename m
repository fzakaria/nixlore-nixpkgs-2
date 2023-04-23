From: "gilacost" <gilacost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password/_1password-gui ssh key support on NixOs (Gnome). 22.11
Date: Sun, 23 Apr 2023 11:25:46 +0000
Message-ID: <222991.c1519041170@nixpkgs.nixlore.dev>
In-Reply-To: <222991@nixpkgs.nixlore.dev>
References: <222991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222991#issuecomment-1519041170
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @matthewpi thank you for your response, it is much appreciated! Apologies for keeping the thread opened but I feel like there are others that use nix as package manager with nix-darwin and home-manager and they might be having a similar issue. The final objective is to connect 1password cli with 1password-gui. By doing this you have ssh keys and github tokens management with ease all handled by 1password. I can only install the gui as a cask and when I try to install it as another package of my home-manager packages,  It does not install it in the `/Applications` folder. In this [commit](https://github.com/gilacost/dot-files/commit/4ef0e0cf1bdd568c9344840a34b478df4256eadb) I added the packages as part of my home-manager packages, would that be what you mean "manually"?
