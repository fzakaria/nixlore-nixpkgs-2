From: "dansteeves68" <dansteeves68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build apache-airflow fails on macOS with 22.05 and python3
Date: Sun, 14 Aug 2022 13:03:57 +0000
Message-ID: <186649.c1214371410@nixpkgs.nixlore.dev>
In-Reply-To: <186649@nixpkgs.nixlore.dev>
References: <186649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186649#issuecomment-1214371410
X-GitHub-Login: dansteeves68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backed up to 21.11 and that does get me a working nix shell! `nix-shell -I nixpkgs=channel:nixos-21.11 --argstr v 3`
