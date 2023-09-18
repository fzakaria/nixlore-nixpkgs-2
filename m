From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between multiple packages' LICENSE file
Date: Mon, 18 Sep 2023 06:31:26 +0000
Message-ID: <254265.c1722822288@nixpkgs.nixlore.dev>
In-Reply-To: <254265@nixpkgs.nixlore.dev>
References: <254265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254265#issuecomment-1722822288
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small progress update:
- erroring is the correct thing to do. nixos builds the env with `ignoreCollisions = true`.
- the correct thing to do would be to move these files to `$out/share/doc/<package name>/`
