From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host will inherit system from invocation and not target host (flake)
Date: Fri, 20 Aug 2021 13:41:41 +0000
Message-ID: <134952.c902701428@nixpkgs.nixlore.dev>
In-Reply-To: <134952@nixpkgs.nixlore.dev>
References: <134952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134952#issuecomment-902701428
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that your shell isn't stripping `#targetHostNameThatIsAarch64` when executing `nixos-rebuild build --target-host <my_aarch64_target_host> --flake .#targetHostNameThatIsAarch64`? `#` is usually a comment character.
