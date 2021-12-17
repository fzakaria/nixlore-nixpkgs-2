From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Fri, 17 Dec 2021 08:06:14 +0000
Message-ID: <126769.c996515967@nixpkgs.nixlore.dev>
In-Reply-To: <126769@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#issuecomment-996515967
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I create a lib/nixos.nix or something?

I don't think we should put NixOS-specific stuff in `nixpkgs/lib` if it can be avoided. Tightly coupling nixpkgs/lib with NixOS would be a step in the wrong direction.
