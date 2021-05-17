From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathToolkit: 2.6.6 -> 2.6.7
Date: Mon, 17 May 2021 23:09:18 +0000
Message-ID: <121491.c842700165@nixpkgs.nixlore.dev>
In-Reply-To: <121491@nixpkgs.nixlore.dev>
References: <121491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121491#issuecomment-842700165
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the derivation to download its source from GitLab [here](https://github.com/NixOS/nixpkgs/commits/dea5e458b9c/pkgs/tools/security/oath-toolkit/default.nix). nix-update does not work. I believe this is because the format of the [oath-toolkit's tags](https://gitlab.com/oath-toolkit/oath-toolkit/-/tags) is quite awful.

Additionally the build process seems to obtain oathtool's version number from git, which is missing in the GitLab source tarball and `oathtool --version` prints the following:

>oathtool (OATH Toolkit) **UNKNOWN**\
Copyright (C) 2009-2021 Simon Josefsson.\
License GPLv3+: GNU GPL version 3 or later <https://gnu.org/licenses/gpl.html>.\
This is free software: you are free to change and redistribute it.\
There is NO WARRANTY, to the extent permitted by law.\
\
Written by Simon Josefsson.
