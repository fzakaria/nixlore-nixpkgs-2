From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudioServerWrapper: inherit meta from rstudio
Date: Wed, 01 Mar 2023 17:08:34 +0000
Message-ID: <205122.c1450508249@nixpkgs.nixlore.dev>
In-Reply-To: <205122@nixpkgs.nixlore.dev>
References: <205122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205122#issuecomment-1450508249
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @teto, sorry this took me a while to get to. I went back through the notes on the original PR:

https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-988500963

it looks like you're correct in determining that `rserver` is the correct program to run, if I remember correctly the `rstudio-server` program is just a shell script to communicate with rstudio-server running as a service. @bcdarwin do you remember if the nixos module uses `rstudio-server`?
