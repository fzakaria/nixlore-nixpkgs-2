From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Mon, 13 Dec 2021 22:18:33 +0000
Message-ID: <150548.r830800749@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#pullrequestreview-830800749
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some notes in addition to the inline comments...
- `pkgs/development/libraries/pipewire/wireplumber.nix` doesn't quite seem like the right place to me, it is still a separate codebase from pipewire. It is however both a daemon and a library...
- something along the lines of `outputs = [ "bin" "out" "dev" "doc" (and/or "man"?) ]` is probably warranted here
