From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Tue, 19 Jan 2021 12:30:41 +0000
Message-ID: <109479.c762811683@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-762811683
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cyril: how to guess the correct hash? IIUC, by reading the [code](https://github.com/NixOS/nixpkgs/blob/9ffd16b3850536094ca36bc31520bb15a6d5a9ef/pkgs/build-support/coq/meta-fetch/default.nix#L19), the `src` attribute is `fetchzip` with https://github.com/coq/coq/archive/V8.13.0.zip as `url` argument. (BTW, the `name` argument of `default-fetcher` is never used.) But the hashes returned by `nix-prefetch-url` and by `nix build` differ.

I don't understand what is happening, I have the same problem. The weird thing is that I did not have to change any of the previous Coq sha256... (e.g. Coq 8.12.0 sha256 from `nix-build` and `nix-pretech-url` are the same) So what's different now?

> Also, what’s wrong with the Greek letters in the file paths?

I don't know, I cannot manage to get `nix-prefetch-url` work for Coq zip's either... I get `warning: Pathname cannot be converted from UTF-8 to current locale.` Although in principle it should be the same sha as for the tarball...
