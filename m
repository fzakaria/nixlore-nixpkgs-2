From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dae: init
Date: Mon, 07 Aug 2023 12:25:34 +0000
Message-ID: <247358.c1667762495@nixpkgs.nixlore.dev>
In-Reply-To: <247358@nixpkgs.nixlore.dev>
References: <247358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247358#issuecomment-1667762495
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing I suggest now is to invert the two latest commits, because in a certain sense the commit that sets `meta.mainProgram` is a dependency of the one creating `nixos/dae`.

Hi Anderson,

Is it really necessary to go into that deep? I mean, we could have set the `mainProgram` without creating the module. Also, even if we don't add it, it would work but display a warning.
