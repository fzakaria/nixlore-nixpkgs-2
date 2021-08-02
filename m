From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.21.2 -> 0.23.1
Date: Mon, 02 Aug 2021 14:21:30 +0000
Message-ID: <131559.c891069009@nixpkgs.nixlore.dev>
In-Reply-To: <131559@nixpkgs.nixlore.dev>
References: <131559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131559#issuecomment-891069009
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There you go. I put all the changes into a temporary commit. kitty in nixpkgs itself seems to build fine but I think furo is broken/not packaged correctly. If I open the kitty source code and execute `nix-shell -I nixpkgs=/path/to/nixpkgs`, then `make app` (I'm on macOS) and then `make docs`, the HTML documentation is broken as the files reference `_static/styles/furo.css`, which was not built or does not exist. I need to compare it to a version of furo installed via pip.
