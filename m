From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Tue, 19 Jan 2021 08:01:03 +0000
Message-ID: <109479.c762670153@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-762670153
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cyril: how to guess the correct hash? IIUC, by reading the [code](https://github.com/NixOS/nixpkgs/blob/9ffd16b3850536094ca36bc31520bb15a6d5a9ef/pkgs/build-support/coq/meta-fetch/default.nix#L19), the `src` attribute is `fetchzip` with https://github.com/coq/coq/archive/V8.13.0.zip as `url` argument. (BTW, the `name` argument of `default-fetcher` is never used.) But the hashes returned by `nix-prefetch-url` and by `nix build` differ.

Also, what’s wrong with the Greek letters in the file paths?

ping @CohenCyril
