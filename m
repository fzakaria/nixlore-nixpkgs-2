From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose leaks python in PATH
Date: Tue, 03 Nov 2020 16:31:57 +0000
Message-ID: <102468.c721237829@nixpkgs.nixlore.dev>
In-Reply-To: <102468@nixpkgs.nixlore.dev>
References: <102468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102468#issuecomment-721237829
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe using something like `symlinkJoin` or whatever is used to construct `system-path` in NixOS with `nix shell` will achieve the needed result?
