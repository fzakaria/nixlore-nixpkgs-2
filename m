From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkShell` alternative that doesn't include stdenv, for use with `direnv` or impure `nix develop`
Date: Tue, 23 Nov 2021 00:03:22 +0000
Message-ID: <147060.c976019483@nixpkgs.nixlore.dev>
In-Reply-To: <147060@nixpkgs.nixlore.dev>
References: <147060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147060#issuecomment-976019483
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You still want to run the setup hooks though? Those do rely on stdenv.
