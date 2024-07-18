From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Thu, 18 Jul 2024 08:56:19 +0000
Message-ID: <255783.c2235985203@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2235985203
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do other people have opinions about using the kill-all script?

For which purpose?
For working around the data corruption issue, the current proposed solution is to use `graceful node shutdown`.

> Maybe we could add a k3s module to [srvos](https://github.com/nix-community/srvos).

I don't have a need for that. But we have [docs](https://github.com/NixOS/nixpkgs/blob/6af07f66608ab150d96866686fa3892901f31bac/pkgs/applications/networking/cluster/k3s/docs/USAGE.md). If you think some example is missing, docs can be improved.
