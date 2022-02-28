From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backend: deprecate phases
Date: Mon, 28 Feb 2022 13:56:01 +0000
Message-ID: <161548.c1054281247@nixpkgs.nixlore.dev>
In-Reply-To: <161548@nixpkgs.nixlore.dev>
References: <161548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161548#issuecomment-1054281247
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first of all you are the maintainer of this packet, so it should be how you want to manage it (using `stdenv.mkDerivation`).
Personally it bothers me a little that the use of `runCommand(Local)` would be perfect here. You really prefer using `stdenv.mkDerivation`?
