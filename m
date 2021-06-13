From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd service execution environment lacks nix-shell
Date: Sun, 13 Jun 2021 02:29:20 +0000
Message-ID: <126723.c860141083@nixpkgs.nixlore.dev>
In-Reply-To: <126723@nixpkgs.nixlore.dev>
References: <126723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126723#issuecomment-860141083
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FTR, alternatively, if you were to inline your script, you could just use absolute paths rather than relying on the `$PATH` variable, so, e.g. in your script you would replace `rsync` with `${pkgs.rsync}/bin/rsync}`. I am only mentioning this for completeness, this is just another option, and using `path` is probably a cleaner solution in your case.
