From: "GregShiner" <GregShiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Image retention (burn in) on high-refresh-rate monitors with nvidia gpu when behind a transparent window
Date: Thu, 18 Jul 2024 20:52:13 +0000
Message-ID: <201924.c2237554451@nixpkgs.nixlore.dev>
In-Reply-To: <201924@nixpkgs.nixlore.dev>
References: <201924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201924#issuecomment-2237554451
X-GitHub-Login: GregShiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems stale but did you ever find a solution? I'm having the exact same issue. 
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240616.b60ebf5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/5w7nhyvrgsa81h0kyifmbl6j97hvlzh5-source`
```
My symptoms are exactly the same as described in the fedora post. I'm using a GTX 1070 ti as well
