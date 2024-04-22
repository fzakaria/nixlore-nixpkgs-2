From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Mon, 22 Apr 2024 15:19:32 +0000
Message-ID: <118115.c2069857477@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-2069857477
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosSystem` used to do too much. I'm proposing to eventually remove unneeded arguments
- https://github.com/NixOS/nixpkgs/pull/305985



> (Not sure where `nixpkgs.lib.nixosSystem` is documented.)

Unfortunately it was never documented.

We should run nixdoc on the flake `lib` (after some processing to remove the Nixpkgs `lib` from the flake `lib`). Something like this would be helpful as a preparation for that:
- https://github.com/NixOS/nixpkgs/pull/305847
