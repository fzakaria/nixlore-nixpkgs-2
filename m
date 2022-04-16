From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: 6.4.0 -> 7.1.0
Date: Sat, 16 Apr 2022 16:07:01 +0000
Message-ID: <167900.c1100698360@nixpkgs.nixlore.dev>
In-Reply-To: <167900@nixpkgs.nixlore.dev>
References: <167900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167900#issuecomment-1100698360
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not been closely watching Octave packages for the past few months due to school. 
To the best of my knowledge, the only use of `unlink` in the package codebase is in:
 https://github.com/NixOS/nixpkgs/blob/7392416a539344c3b3d19c7e6cb7f4e6f49f72aa/pkgs/development/interpreters/octave/build-env.nix#L32

I will not be able to look into this issue in-depth until after the first week of May, again due to school.
