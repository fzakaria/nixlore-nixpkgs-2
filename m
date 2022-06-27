From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitignoreSource` fails with `nix/master` with flakes due to "The path ~/.gitconfig can not be resolved in pure mode"
Date: Mon, 27 Jun 2022 07:31:42 +0000
Message-ID: <179172.c1166988573@nixpkgs.nixlore.dev>
In-Reply-To: <179172@nixpkgs.nixlore.dev>
References: <179172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179172#issuecomment-1166988573
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is most likely due to the usage of the tilde in the path. Nix' behavior regarding this has been changed in nixos/nix#6698. I'm not sure though, if the error you're seeing is an intended effect of that pr.
