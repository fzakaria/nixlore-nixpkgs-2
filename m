From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 18 Jul 2023 04:01:09 +0000
Message-ID: <177578.c1639344726@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1639344726
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a new version that just adjusts the sh `if`s to use `-n`, and uses `git rev-parse --show-toplevel` to figure out the path within make-deps.sh.  The patchelf idea didn't seem to pan out, but if there are any other ideas in that vein, I can try them out.
