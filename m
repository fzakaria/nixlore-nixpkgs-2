From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmonadctl: init at 0.17.0
Date: Tue, 12 Jul 2022 10:24:09 +0000
Message-ID: <181163.r1035568200@nixpkgs.nixlore.dev>
In-Reply-To: <181163@nixpkgs.nixlore.dev>
References: <181163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181163#pullrequestreview-1035568200
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add your package to `pkgs/top-level/release-haskell.nix` to the section with the top level haskell packages? This will make sure CI tests this package & failures are noticed.
