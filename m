From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Pull in the mime-types database
Date: Sun, 14 Mar 2021 11:43:05 +0000
Message-ID: <113908.c798892691@nixpkgs.nixlore.dev>
In-Reply-To: <113908@nixpkgs.nixlore.dev>
References: <113908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113908#issuecomment-798892691
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/commit/b861209521aacada646a209e4c5370cc97cffe3c mimetypes was converted to a fixed-output derivation. `postFetch` is not available for builtins.fetchurl.
