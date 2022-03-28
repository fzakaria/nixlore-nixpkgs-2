From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breitbandmessung build fails due to missing command: autoPatchelfFile
Date: Mon, 28 Mar 2022 14:46:08 +0000
Message-ID: <166086.c1080747768@nixpkgs.nixlore.dev>
In-Reply-To: <166086@nixpkgs.nixlore.dev>
References: <166086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166086#issuecomment-1080747768
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`breitbandmessung` is part of nixpkgs, but it also seems to be the only package in here that uses `autoPatchelfFile`:
https://github.com/NixOS/nixpkgs/blob/ce8cbe3c01fd8ee2de526ccd84bbf9b82397a510/pkgs/applications/networking/breitbandmessung/default.nix#L104
