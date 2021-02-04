From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resilio: add sharedFolders type
Date: Thu, 04 Feb 2021 00:17:27 +0000
Message-ID: <111432.r582930374@nixpkgs.nixlore.dev>
In-Reply-To: <111432@nixpkgs.nixlore.dev>
References: <111432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111432#pullrequestreview-582930374
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, thanks!

(FWIW: I checked by running `with lib; (types.listOf (types.attrsOf types.anything)).check` on the example here inside of `nix repl`.)

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
