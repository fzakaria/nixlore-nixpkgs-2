From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-vaapi-driver requires kernel modesetting
Date: Wed, 01 Jun 2022 16:35:29 +0000
Message-ID: <169245.c1143852975@nixpkgs.nixlore.dev>
In-Reply-To: <169245@nixpkgs.nixlore.dev>
References: <169245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169245#issuecomment-1143852975
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to have mucked up my previously-working `vaapiVdpau`-based setup in the upgrade from 21.11 to 22.05. I'd at least like a way to turn it off... for the moment I suppose I'll just set `LIBVA_DRIVER_NAME=vdpau` globally.
