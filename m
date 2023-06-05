From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayfire plugins wrapper badly written
Date: Mon, 05 Jun 2023 08:32:34 +0000
Message-ID: <235325.c1576356594@nixpkgs.nixlore.dev>
In-Reply-To: <235325@nixpkgs.nixlore.dev>
References: <235325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235325#issuecomment-1576356594
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayfire's wrapper really needs improvement, my `wcm` will repeatedly import wf-shell's configuration，and cannot correctly parse `wayfire-plugins-extra`

I refactored part of the code，still work in progress https://github.com/NixOS/nixpkgs/pull/236041
