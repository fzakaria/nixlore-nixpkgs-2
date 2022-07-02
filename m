From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: init at 6.22
Date: Sat, 02 Jul 2022 22:48:08 +0000
Message-ID: <178893.c1172974362@nixpkgs.nixlore.dev>
In-Reply-To: <178893@nixpkgs.nixlore.dev>
References: <178893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178893#issuecomment-1172974362
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails for me with:
```
error: undefined variable 'dateutil'

       at /home/azahi/.cache/nixpkgs-review/pr-178893-2/nixpkgs/pkgs/tools/admin/gam/default.nix:26:5:

           25|   propagatedBuildInputs = with python3.pkgs; [
           26|     dateutil
             |     ^
           27|     distro
(use '--show-trace' to show detailed location information)
```

Have you rebased with master?
