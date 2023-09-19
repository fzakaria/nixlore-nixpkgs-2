From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Tue, 19 Sep 2023 16:17:49 +0000
Message-ID: <255657.c1726023180@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1726023180
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is starting to look like a feature request for a `repack` option for `fetchZip`

wouldn't this change need to be matched in `nix-prefetch-url`?

(seems like there's already issues about a mismatch between the two, https://github.com/NixOS/nixpkgs/issues/111508, https://github.com/NixOS/nix/issues/4499
maybe the solution is to share an implementation between `fetchZip` and `nix-prefetch-url`?
(which seems to be the approach taken by [nix-prefetch](https://github.com/msteen/nix-prefetch)))
