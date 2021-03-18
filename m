From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bird*: enable config files outside the store, propagate reload errors to systemd
Date: Thu, 18 Mar 2021 13:30:54 +0000
Message-ID: <116743.c801927881@nixpkgs.nixlore.dev>
In-Reply-To: <116743@nixpkgs.nixlore.dev>
References: <116743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116743#issuecomment-801927881
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm a bit sad `birdc configure` doesn't propagate reload errors to its exit status, but it seems there's currently no way to do the checking differently?
