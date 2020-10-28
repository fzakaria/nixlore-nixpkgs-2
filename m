From: "jmercouris" <jmercouris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Wed, 28 Oct 2020 21:41:38 +0000
Message-ID: <100707.c718225345@nixpkgs.nixlore.dev>
In-Reply-To: <100707@nixpkgs.nixlore.dev>
References: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707#issuecomment-718225345
X-GitHub-Login: jmercouris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to do a nixos-rebuild switch and received the following error:

`error: undefined variable 'services' at /path/to/nixpkgs/on/my/machine nixos/modules/services/x11/display-managers/sddm.nix:12:13`

thanks,

-John
