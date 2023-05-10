From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use a unique tmpdir for VDE sockets
Date: Wed, 10 May 2023 08:30:19 +0000
Message-ID: <231032.c1541573691@nixpkgs.nixlore.dev>
In-Reply-To: <231032@nixpkgs.nixlore.dev>
References: <231032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231032#issuecomment-1541573691
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not happen at all in the nix sandbox, you're right.

Plz help me understand your usecase... are you building the driver of multiple tests and execute them in parallel outside the sandbox, by running the built driver script in your local terminal?
