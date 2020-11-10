From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.wayland does not compile
Date: Tue, 10 Nov 2020 12:43:49 +0000
Message-ID: <103193.c724678524@nixpkgs.nixlore.dev>
In-Reply-To: <103193@nixpkgs.nixlore.dev>
References: <103193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103193#issuecomment-724678524
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what happens here tbh. From the output the error seems to be coming from `libxml2` but the Nix expressions do add `zlib` to `propagatedBuildInputs`. I have no idea what the real cause could be.
