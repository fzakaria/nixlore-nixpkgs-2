From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam can't run Cyberpunk 2077 via Proton 5.13 (even though it should)
Date: Fri, 11 Dec 2020 04:50:54 +0000
Message-ID: <106571.c742967121@nixpkgs.nixlore.dev>
In-Reply-To: <106571@nixpkgs.nixlore.dev>
References: <106571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106571#issuecomment-742967121
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/100655.

Basically, Pressure Vessel (Steam's new container runtime that new versions of Proton are built on) has some incompatibilities with Nix that will require changes on both our end and Pressure Vessel's end.

In the mean time, try Proton 4.x or Proton-GE 5.9 (no later.)
