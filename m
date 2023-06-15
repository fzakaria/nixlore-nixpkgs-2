From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing from 22.11 to 23.05 has broken libGL
Date: Thu, 15 Jun 2023 14:45:32 +0000
Message-ID: <237938.c1593207228@nixpkgs.nixlore.dev>
In-Reply-To: <237938@nixpkgs.nixlore.dev>
References: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938#issuecomment-1593207228
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using a flake for your configuration, then the channels from the `nix-info` output don't matter. Your version comes from the flake inputs and is stored in `flake.lock`. (The `stateVersion`'s are based on initial setup values and don't/shouldn't change for versions)

Is your config in a public repo?
