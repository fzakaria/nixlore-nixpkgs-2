From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Sat, 24 Feb 2024 15:42:16 +0000
Message-ID: <255657.c1962405103@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1962405103
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switched to a separate PR for this, #291178

and after using `nix-prefetch` i've now realized a package local workaround for the output limit wouldn't have to be duplicated in the prefetcher as it would reuse it just the same as reusing the fetchZip one

but since i've got an apparently working general solution...
