From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs has (SRI?) hashes that the Nix version in use on travis-ci (2.0.4) can't handle
Date: Mon, 01 Jun 2020 13:06:50 +0000
Message-ID: <89275.c636850348@nixpkgs.nixlore.dev>
In-Reply-To: <89275@nixpkgs.nixlore.dev>
References: <89275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89275#issuecomment-636850348
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't bump minver too often because then people with older NixOS systems can't upgrade easily anymore, see https://github.com/NixOS/nixpkgs/issues/46387
