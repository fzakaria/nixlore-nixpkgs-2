From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk* build requires lots of RAM
Date: Sun, 23 Oct 2022 19:09:32 +0000
Message-ID: <195522.c1288178117@nixpkgs.nixlore.dev>
In-Reply-To: <195522@nixpkgs.nixlore.dev>
References: <195522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195522#issuecomment-1288178117
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the `webkitgtk*` builds often get out of RAM even on Hydra recently, so it's certainly something that's worth improving.

EDIT: recent example failures:
 - https://hydra.nixos.org/build/196426003#tabs-buildsteps
 - https://hydra.nixos.org/build/196426031#tabs-buildsteps
 - https://hydra.nixos.org/build/196426700#tabs-buildsteps
 - https://hydra.nixos.org/build/196426537#tabs-buildsteps
