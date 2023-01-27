From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 27 Jan 2023 14:40:17 +0000
Message-ID: <212795.c1406593371@nixpkgs.nixlore.dev>
In-Reply-To: <212795@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#issuecomment-1406593371
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rustc and cargo were on purpose not propagated by the cargo setup hook so that the hook also functions with different rustc cargo versions. Thus this needs to be undone.

That is something I asked for but got no response. A drop of the package changes is easy. Updating the packages will be more complicated.

> The setup hooks are also defined separately from the package. This is for a similar reason; users should be able to use the package without having the hook running.

@FRidh and where they should be created actually? I found that python setup hooks are being created in `pkgs/development/interpreters/python/hooks/default.nix`. Should I move hook there?
