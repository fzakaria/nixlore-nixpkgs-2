From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Fri, 22 Apr 2022 16:37:01 +0000
Message-ID: <169447.c1106681644@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1106681644
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra binaries are now symlinked. Peazip gets symlinked from $out/res/bin to $out/bin too. However it only "works" if started from the $out/res/bin directory. So the symlink is kind of useless. How do we make it work? Can we tell Nix to include certain files fom the $out/res/bin directory in the PATH?
