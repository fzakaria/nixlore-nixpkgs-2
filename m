From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jupyter: add env kernel option
Date: Fri, 14 Oct 2022 11:28:42 +0000
Message-ID: <118036.c1278880527@nixpkgs.nixlore.dev>
In-Reply-To: <118036@nixpkgs.nixlore.dev>
References: <118036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118036#issuecomment-1278880527
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other possible kernel settings that don't have matching options:

https://github.com/NixOS/nixpkgs/blob/ba187fbdc5e35322c7dff556ef2c47bddfd6e8d7/pkgs/applications/editors/jupyter/kernel.nix#L42

We should probably add them all or give the submodule a JSON `freeformType` following [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1) (possibly both).
