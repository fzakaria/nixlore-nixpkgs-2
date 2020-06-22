From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Nightly is missing a library
Date: Mon, 22 Jun 2020 22:08:56 +0000
Message-ID: <91314.c647793877@nixpkgs.nixlore.dev>
In-Reply-To: <91314@nixpkgs.nixlore.dev>
References: <91314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91314#issuecomment-647793877
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are currently using `patchelf` in `rustup` internally to set the elf interpreter. Looks like we need to extend this to also extend the RPATH to add zlib. If someone makes a PR, I will review it! Not sure when I would get to implement that myself.
