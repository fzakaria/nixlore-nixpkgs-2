From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: init at 0.8.0.0
Date: Sat, 05 Nov 2022 00:10:54 +0000
Message-ID: <199442.c1304350864@nixpkgs.nixlore.dev>
In-Reply-To: <199442@nixpkgs.nixlore.dev>
References: <199442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199442#issuecomment-1304350864
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The closure size is still enormous

Yea, do we know what the standard practice on nixpkgs is to reduce the size of final Haskell packages (in `pkgs.*`)? I've used `remove-references-to` in the past but that's a somewhat manual process. 

cf. https://github.com/EmaApps/emanote/issues/295
