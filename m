From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Wed, 22 Nov 2023 17:55:36 +0000
Message-ID: <259901.c1823231468@nixpkgs.nixlore.dev>
In-Reply-To: <259901@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#issuecomment-1823231468
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that goes against `mv $out/bin/localsend_app $out/bin/localsend` which was merged in this PR. Either the desktop application is moved back to `localsend_app`, or `mainProgram` is changed to point to `localsend`. The current state is that `nix run nixpkgs#localsend` does not works since it points at a binary that does not exist.
