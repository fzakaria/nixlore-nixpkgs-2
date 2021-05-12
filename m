From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: `-post-stop` command not found if publicKey has "\n".
Date: Wed, 12 May 2021 07:30:02 +0000
Message-ID: <119312.c839534649@nixpkgs.nixlore.dev>
In-Reply-To: <119312@nixpkgs.nixlore.dev>
References: <119312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119312#issuecomment-839534649
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that the wireguard module should concern itself with this kind of thing, attempting to santise or modify user input here seems like a somewhat sisyphean task that will result in unexpected behaviour and unnesscessary maintaince overhead.

As a side note are you aware of [`lib.strings.fileContents`](https://github.com/NixOS/nixpkgs/blob/03afdb6962ca66c4ace18e22300ef353d4f11d17/lib/strings.nix#L731)?
