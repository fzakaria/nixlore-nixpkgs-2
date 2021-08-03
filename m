From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glimpse fails to launch: "GEGL operation missing"
Date: Tue, 03 Aug 2021 22:12:38 +0000
Message-ID: <132405.c892200908@nixpkgs.nixlore.dev>
In-Reply-To: <132405@nixpkgs.nixlore.dev>
References: <132405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132405#issuecomment-892200908
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh nice, didn't think about using a pure nix-shell to circumvent already installed packages clouding the issue. Now I'm able to reproduce the issue. Will add graphviz as runtime dependency then.
