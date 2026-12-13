From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] boost193: 1.93.0-beta1 -> 1.93.0, boost{180,182,189}: drop, nix: use boost193, clean up nix reverse dependencies
Date: Sun, 13 Dec 2026 12:18:05 +0000
Message-ID: <601518.c7672044979@nixpkgs.nixlore.dev>
In-Reply-To: <601518@nixpkgs.nixlore.dev>
References: <601518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601518#issuecomment-7672044979
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh at the moment I'd prefer to just address the more pressing issue of nix. Boost is pretty unmaintained in nixpkgs in my experience. What could be removed I removed. Some other versions are required by cuda while others are used some ancient abandonware that hasn't been updated in a long time.

Also I'd rather not have the nix changes go through staging for now.
