From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate transitive closure of dependencies in `texlive.combine`
Date: Fri, 20 Nov 2020 18:08:29 +0000
Message-ID: <104392.c731328247@nixpkgs.nixlore.dev>
In-Reply-To: <104392@nixpkgs.nixlore.dev>
References: <104392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104392#issuecomment-731328247
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know we are respecting all of the upstream dependencies. If you have any new additions please send them to the upstream bug tracker at tex-live@tug.org. If there is an interest, we can add overrides for missing dependencies to our overrides https://github.com/NixOS/nixpkgs/blob/7cf7fb7948ea9fae7821a0f4ce5d5872ba979cae/pkgs/tools/typesetting/tex/texlive/default.nix#L60
