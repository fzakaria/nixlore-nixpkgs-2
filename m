From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasm-pack attempts to build or download and run executables.
Date: Fri, 04 Mar 2022 21:28:10 +0000
Message-ID: <156890.c1059544349@nixpkgs.nixlore.dev>
In-Reply-To: <156890@nixpkgs.nixlore.dev>
References: <156890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156890#issuecomment-1059544349
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can change the default of this flag on NixOS. It doesn't work anyways on NixOS so it just saves a lot of time and energy having it trying to compile some rust programs before failing.

I've given up on wasm-pack now so I probably won't bother fixing this myself.
