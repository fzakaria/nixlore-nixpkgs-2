From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Treat any build/target host as non-local
Date: Thu, 05 Jan 2023 10:42:55 +0000
Message-ID: <148921.c1372053486@nixpkgs.nixlore.dev>
In-Reply-To: <148921@nixpkgs.nixlore.dev>
References: <148921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148921#issuecomment-1372053486
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it would help to move `if [[ -z "$buildHost" ]]; then buildHost="$targetHost" fi` to the `--target-host|t)` case.
