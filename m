From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Orbit
Date: Mon, 31 Aug 2020 09:21:44 +0000
Message-ID: <94555.c683668184@nixpkgs.nixlore.dev>
In-Reply-To: <94555@nixpkgs.nixlore.dev>
References: <94555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94555#issuecomment-683668184
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second this, it looks like a very useful tool for debugging a project I'm working on.

I think we might be in need of a Nix wrapper akin to the ones for Cargo or Maven to get this into Nixpkgs? Running the build according to the build instructions will attempt to download and build C(++) and Python dependencies from around the web via Conan. This, as expected, fails due to the restricted network access inside the build process, and disabling the sandbox produces utterly broken binaries.
