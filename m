From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cryptpad: 3.20.1 -> 4.9.0
Date: Mon, 09 Aug 2021 15:33:19 +0000
Message-ID: <133202.c895323764@nixpkgs.nixlore.dev>
In-Reply-To: <133202@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202#issuecomment-895323764
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Added some commits:
 - Removed script dependency on old nixpkgs (maybe this fixes the script for darwin as well)
 - use nodejs12 for cryptpad

> I've got some small formatting differences.
> Would you mind running the `nixpkgs-fmt` ?

AFAIK there is no community consensus on formatting. And as long as this is the case I see no point in spending time on subtle differences. It's not even clear which formatting tool is the `correct` one. If I'm wrong, please let me know.

> Last but not least, do you have a nixos server ? Did you try to run this ?

I did not yet test the module. That still needs to be done before this can be merged.

> on the nixkgs dev somebody mentioned that bower2nix also works with node-10

I did that now and therefore got rid of the outdated nixpkgs in the script. Thanks a lot for the hint.
