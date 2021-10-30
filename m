From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Sat, 30 Oct 2021 15:33:40 +0000
Message-ID: <143732.c955338187@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-955338187
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, agreed. I did state this in the OP:

> I have added the platforms as they are listed in RFC #46 almost verbatim because they include the compiler and libc and further properties like which linker or whether the platform uses static libraries. Should this rather use system triples as in lib/systems/examples.nix, e.g., aarch64-unknown-linux-android? Or perhaps platforms should be represented as attrsets rather than strings?
