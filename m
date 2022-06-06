From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python: Avoid infinite recursion in node definitions
Date: Mon, 06 Jun 2022 16:59:41 +0000
Message-ID: <144110.c1147669839@nixpkgs.nixlore.dev>
In-Reply-To: <144110@nixpkgs.nixlore.dev>
References: <144110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144110#issuecomment-1147669839
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've translated this PR's logic into part of a module in https://github.com/NixOS/nixpkgs/pull/176557, [`testScript.nix`](https://github.com/NixOS/nixpkgs/pull/176557/files#diff-88c57fdf324fd0762a1e768df5a8b5d6dcfd3e9aa46428dee16cb256dd0efbe9). I think we'll resolve it that way.
