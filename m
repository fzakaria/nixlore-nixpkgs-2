From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyaml: init at 6.2.5-1, update almost all luarocks generated packages
Date: Sat, 06 Jun 2020 12:42:00 +0000
Message-ID: <89632.c640054952@nixpkgs.nixlore.dev>
In-Reply-To: <89632@nixpkgs.nixlore.dev>
References: <89632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89632#issuecomment-640054952
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you not update the lua packages version ? (but just change the url so that it uses mirrors instead). I am afraid this would break other things.
As for the pulseaudio one, I wanted to move it to generated too see https://github.com/NixOS/nixpkgs/pull/78565 but didn't have the time: you would need to remove it from lua-packages.nix too cc @doronbehar
