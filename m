From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix python module incorrectly advertises python 3.7 support
Date: Thu, 13 Jan 2022 09:12:22 +0000
Message-ID: <154437.c1011939781@nixpkgs.nixlore.dev>
In-Reply-To: <154437@nixpkgs.nixlore.dev>
References: <154437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154437#issuecomment-1011939781
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using an EOL release, I just think it would be nicer to do it properly. You can reproduce it by doing `nix-shell -p python37.withPackages (pkgs: pkgs.mautrix)`. I do think it will most likely not affect anyone though.
