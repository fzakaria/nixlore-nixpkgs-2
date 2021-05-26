From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Wed, 26 May 2021 11:14:48 +0000
Message-ID: <124401.c848683266@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-848683266
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/111194, which proposes adding an environment variable for the NSS search path, and https://gist.github.com/Infinisil/3366e7dfc9a01f6eeb25b5cb475cc585 which proposes a generic environment variable.
