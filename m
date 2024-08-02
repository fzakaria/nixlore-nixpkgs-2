From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Fri, 02 Aug 2024 13:03:30 +0000
Message-ID: <249364.c2265363059@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2265363059
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad it works :).

The infinite recursion seems strange. Were you using the overlay I posted? In that case, you indeed have to also use `programs.espanso-capdacoverride.package = pkgs._espanso-orig` from my post (or something similar adapted to espanso-wayland)  to avoid the infinite recursion (I think). If you were not using the overlay I'm not sure why its complained about the infinite recursion; in that case I'll take a look later (I'm using it myself actually very similar to you with an unstable espanso-wayland package)
