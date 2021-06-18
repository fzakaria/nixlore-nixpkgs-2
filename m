From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: add 21.04.0.11
Date: Fri, 18 Jun 2021 17:18:25 +0000
Message-ID: <127254.c864176309@nixpkgs.nixlore.dev>
In-Reply-To: <127254@nixpkgs.nixlore.dev>
References: <127254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127254#issuecomment-864176309
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a wild guess, perhaps it's related to

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/remote/citrix-workspace/generic.nix#L119-L121

Haven't read through the changelog, but back when I wrote this, you had to use `-icaroot` for `wfica` and maybe that has changed now?
