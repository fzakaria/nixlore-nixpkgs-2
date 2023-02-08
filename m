From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex-tidy: init at 1.8.5
Date: Wed, 08 Feb 2023 10:01:31 +0000
Message-ID: <213590.c1422334837@nixpkgs.nixlore.dev>
In-Reply-To: <213590@nixpkgs.nixlore.dev>
References: <213590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213590#issuecomment-1422334837
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Hi, I've seen 3 solution being used for NPM based projects:
- `buildNpmPackage` which is mentioned first in the docs and is being used 40+ times (currently) in this repo
- `node2nix` which seems to be used for 15 packages
- the generated file that NickCao suggested, which is used by 406 packages

The stable manual does not mention a preferred solution, as far as I can tell.
The unstable manual seem to suggest [the solution i used is the preferred one](https://nixos.org/manual/nixpkgs/unstable/#id-1.5.8.22.6.10).

What exactly is the preferred solution? This app in particular has no dependencies and is easy to package either way, but the documentation on best practices is kind of lacking.
