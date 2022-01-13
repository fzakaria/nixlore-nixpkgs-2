From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 21.3.x resulting in flickering on Intel GPUs
Date: Thu, 13 Jan 2022 19:53:23 +0000
Message-ID: <153377.c1012458239@nixpkgs.nixlore.dev>
In-Reply-To: <153377@nixpkgs.nixlore.dev>
References: <153377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153377#issuecomment-1012458239
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it was indeed too close for the patch to land in Mesa 21.3.4.

However, now there's at least an alternative patch from Paulo Zanoni (the Intel developer) and Giuseppe Ghibò (author of the other patch) and others confirmed that it's working: https://gitlab.freedesktop.org/mesa/mesa/-/issues/5731#note_1214181

I've included that patch in https://github.com/NixOS/nixpkgs/pull/154926. Does someone have time to test it (https://nixos.wiki/wiki/OpenGL#Testing_Mesa_updates) and report if it indeed fixes the issues?
