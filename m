From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 20:44:39 +0000
Message-ID: <100655.c771970558@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771970558
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its apparently unable to find libexpat. Is it easy for you to add `expat` to the multiPkgs dependencies of `/pkgs/games/steam/fhsenv.nix` in a local repo? If not, I can add it to mine, though there may be other dependencies and we'll need to go back and forth a little. When adding, it must be done at the first part of multiPkgs, before the if.
