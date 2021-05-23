From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh does not start g-s-d
Date: Sun, 23 May 2021 21:48:33 +0000
Message-ID: <123735.c846629150@nixpkgs.nixlore.dev>
In-Reply-To: <123735@nixpkgs.nixlore.dev>
References: <123735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123735#issuecomment-846629150
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe those systemd user services should, somehow, be part of the NixOS phosh configuration.

I don't know how this could be handled, but ideally enabling posh should, by default, enable this. Or if not by default enabled, a second option like `phosh.enableUserService = true`.

@jtojnar anything against doing this way? Not sure if this can cause trouble.
