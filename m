From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pymol complains that Qt is not available
Date: Fri, 23 Sep 2022 19:37:53 +0000
Message-ID: <192555.c1256603631@nixpkgs.nixlore.dev>
In-Reply-To: <192555@nixpkgs.nixlore.dev>
References: <192555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192555#issuecomment-1256603631
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks; should be fixed by that pull request. `nix run "github:samlich/nixpkgs#pymol"` should work. Since I'm not on unstable, I have to use `QT_PLUGIN_PATH="" nix run "github:samlich/nixpkgs#pymol"` though.
