From: "mawalu" <mawalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host will inherit system from invocation and not target host (flake)
Date: Mon, 02 Jan 2023 22:12:11 +0000
Message-ID: <134952.c1369242147@nixpkgs.nixlore.dev>
In-Reply-To: <134952@nixpkgs.nixlore.dev>
References: <134952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134952#issuecomment-1369242147
X-GitHub-Login: mawalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, yes that fixes the problem. I think I tried `--no-build-nix`, which does the same think as `--fast` according to the docs, but does not solve this issue.
