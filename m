From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patches for CVE-2022-3626, CVE-2022-3627, CVE-2022-3597, CVE-2022-3598 & CVE-2022-3570
Date: Fri, 11 Nov 2022 20:01:29 +0000
Message-ID: <197357.c1312148002@nixpkgs.nixlore.dev>
In-Reply-To: <197357@nixpkgs.nixlore.dev>
References: <197357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197357#issuecomment-1312148002
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. I think maybe not. Also noticed that 22.05 still had a separate libtiff for aarch64-darwin, to which none of the patches seem to have been applied:

https://github.com/NixOS/nixpkgs/blob/staging-22.05/pkgs/development/libraries/libtiff/aarch64-darwin.nix
