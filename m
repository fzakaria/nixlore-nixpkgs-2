From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron,google-chrome: Ozone/Wayland is broken
Date: Thu, 19 May 2022 21:13:06 +0000
Message-ID: <158175.c1132213038@nixpkgs.nixlore.dev>
In-Reply-To: <158175@nixpkgs.nixlore.dev>
References: <158175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158175#issuecomment-1132213038
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggest we close this (@primeos) and open specific issues for each problem to get things in good shape (and we can still reference this one to act as an index).

The VSCode instability I mentioned is tracked upstream in https://github.com/microsoft/vscode/issues/148507.

Obsidian is running very well for me native, however it needs a wrapper patch to use wayland by default or respect `NIXOS_OZONE_WL=1`. For now launch with `obsidian --ozone-platform=wayland`.
