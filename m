From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anonymous NixOS modules (e.g. from flakes) cannot be disabled
Date: Thu, 25 Feb 2021 15:57:16 +0000
Message-ID: <114131.c786006783@nixpkgs.nixlore.dev>
In-Reply-To: <114131@nixpkgs.nixlore.dev>
References: <114131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114131#issuecomment-786006783
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bqv: Every module you access over the flake API (the attr `nixosModules`) is anonymous, as is every module you access over the [NUR](https://github.com/nix-community/NUR/). To not use it anonymously, you have to utilize the underlying file structure, which defeats one main purpose of flakes, namely a consistent Nix API for different projects.

What do you mean by *“manual building”*?
