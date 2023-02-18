From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.12p2 -> 1.9.13
Date: Sat, 18 Feb 2023 20:50:25 +0000
Message-ID: <216463.c1435766433@nixpkgs.nixlore.dev>
In-Reply-To: <216463@nixpkgs.nixlore.dev>
References: <216463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216463#issuecomment-1435766433
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

mysql-workbench fails to build in the same way on master.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux (non-nixos)
- [x] executables tested on x86_64-linux (non-nixos)
    - tested only the basic functionalities of `sudo`, `sudoedit`, `visudo`, and checked that the other executables could be invoked without obvious problem.
- [x] all depending packages build
