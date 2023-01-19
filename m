From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild cannot be made to build locally with a remote target
Date: Thu, 19 Jan 2023 01:03:44 +0000
Message-ID: <211459.c1396308228@nixpkgs.nixlore.dev>
In-Reply-To: <211459@nixpkgs.nixlore.dev>
References: <211459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211459#issuecomment-1396308228
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would frankly expect (and documentation implies the same) that _not_ specifying `--build-host` would cause the build to happen locally (i.e. on the machine where `nixos-rebuild` is run). Do you know why that's not the implemented behaviour?
