From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newly released unstable small breaks stable nixops
Date: Wed, 28 Dec 2022 19:08:40 +0000
Message-ID: <208123.c1366862405@nixpkgs.nixlore.dev>
In-Reply-To: <208123@nixpkgs.nixlore.dev>
References: <208123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208123#issuecomment-1366862405
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

loaOf was removed in https://github.com/nixos/nixpkgs/commit/c8c538f2ab2432f2dd1eb637657c1bf5b54a147f after many years of being deprecated

nixops at 1.7 still had loaOf being used as it was released(2019) before the type was deprecated https://github.com/NixOS/nixops/blob/v1.7/nix/gce.nix#L405

also cc @roberth
