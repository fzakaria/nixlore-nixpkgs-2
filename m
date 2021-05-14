From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: `-post-stop` command not found if publicKey has "\n".
Date: Fri, 14 May 2021 09:38:00 +0000
Message-ID: <119312.c841133732@nixpkgs.nixlore.dev>
In-Reply-To: <119312@nixpkgs.nixlore.dev>
References: <119312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119312#issuecomment-841133732
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that the wireguard module should concern itself with this kind of thing, attempting to santise or modify user input here seems like a somewhat sisyphean task that will result in unexpected behaviour and unnesscessary maintaince overhead.
> 
> As a side note are you aware of [`lib.strings.fileContents`](https://github.com/NixOS/nixpkgs/blob/03afdb6962ca66c4ace18e22300ef353d4f11d17/lib/strings.nix#L731)?

But shouldn't the type just not allow linebreaks?
