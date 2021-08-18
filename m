From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-backgrounds: stable image paths
Date: Wed, 18 Aug 2021 03:26:00 +0000
Message-ID: <134509.c900784167@nixpkgs.nixlore.dev>
In-Reply-To: <134509@nixpkgs.nixlore.dev>
References: <134509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134509#issuecomment-900784167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also need to make sure that gnome-backgrounds is installed to `environment.systemPackages` (probably should add a comment that the settings depend on it being installed globally next to the line in the NixOS module) and that the directory containing backgrounds is listed in `environment.pathsToLink` (in accordance with https://github.com/NixOS/nixpkgs/issues/47173).
