From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm-dda: 0.E-3 -> 0.F, cataclysm-dda-git: 2020-12-09 -> 2021-07-03
Date: Sun, 04 Jul 2021 01:53:25 +0000
Message-ID: <129150.c873499204@nixpkgs.nixlore.dev>
In-Reply-To: <129150@nixpkgs.nixlore.dev>
References: <129150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129150#issuecomment-873499204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like x86_64-darwin is failing because it can't figure out `OSX_MIN`, but I'm not quite sure what that would that should be set to, or how else to fix it.

The version of our apple_sdk I think. https://github.com/NixOS/nixpkgs/blob/7eaa130f54d3f90dc287db7063da61afafbb6b24/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L7
