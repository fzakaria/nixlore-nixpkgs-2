From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild test leaves around result link with a flake configuration
Date: Sun, 24 Apr 2022 22:00:43 +0000
Message-ID: <170000.c1107926171@nixpkgs.nixlore.dev>
In-Reply-To: <170000@nixpkgs.nixlore.dev>
References: <170000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170000#issuecomment-1107926171
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the GC quicks in before `current-system` is set there is a race condition. I think `"${tmpDir}/result"` would be enough to prevent that though, but I haven't looked at it in-depth.
