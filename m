From: "nixdaemon" <nixdaemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmw-tes3mp: 0.7.1 -> 0.7.0-alpha
Date: Sat, 08 Jan 2022 04:40:10 +0000
Message-ID: <153944.c1007884528@nixpkgs.nixlore.dev>
In-Reply-To: <153944@nixpkgs.nixlore.dev>
References: <153944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153944#issuecomment-1007884528
X-GitHub-Login: nixdaemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems this pr is what breaks this https://github.com/NixOS/nixpkgs/pull/123607

this pr rectifies ffmpeg3 vulns, but also changes the branch used from a stable build to an indev build, breaking compatibility with currently hosted public servers as a unintended side effect.

cc @peterhoeg as you're listed as the maintainer in the nix file
