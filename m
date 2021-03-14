From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: init at unstable-2021-03-09
Date: Sun, 14 Mar 2021 00:53:10 +0000
Message-ID: <116253.c798809808@nixpkgs.nixlore.dev>
In-Reply-To: <116253@nixpkgs.nixlore.dev>
References: <116253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116253#issuecomment-798809808
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't you just use `buildRustPackage` and pass cargoUpdateHook to that?
 It looks like that would accomplish the same thing: https://github.com/NixOS/nixpkgs/blob/86c7e9297d57437822ba166df98cc47f17ef255b/pkgs/build-support/rust/default.nix#L65.

Otherwise package looks great!
