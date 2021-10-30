From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Sat, 30 Oct 2021 12:38:47 +0000
Message-ID: <143732.c955203047@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-955203047
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, is that file more authoritative and are the doubles enough information to disambiguate between the platforms or do we need `triples.nix`?

@r-burns, this is exactly intended to start this discussion. I did note the relative lack of information currently in `supported.nix` and in the diff you can see I'm including the compiler, linker, etc. However, this is not in a structured way because I'm not sure whether doubles or triples would be enough or whether we should simply give up strings altogether and make an attrset for each platform.

You say `supported.nix` should be generated from "the platform list" but that list doesn't exist and since the list is all about which platforms are supported at what tiers in Nixpkgs this file looks like the best candidate so far to be augmented into being the official "platform list."
