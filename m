From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Sat, 16 Jul 2022 13:27:46 +0000
Message-ID: <178258.c1186185021@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1186185021
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres

https://logs.nix.ci/?key=nixos/nixpkgs.178258&attempt_id=e25330d5-477b-4013-a8bd-d78be077ca6a

The `` header could not be found, but Clang 14 should have it according to:

https://en.cppreference.com/w/cpp/compiler_support/20

Does `llvmPackages_14` not contain the header? Or am I missing something?
