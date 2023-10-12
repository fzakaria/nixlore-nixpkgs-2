From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: substituteStream: deprecate `--replace` in favor of `--replace-{fail,warn,quiet}`
Date: Thu, 12 Oct 2023 21:49:56 +0000
Message-ID: <260776.c1760410511@nixpkgs.nixlore.dev>
In-Reply-To: <260776@nixpkgs.nixlore.dev>
References: <260776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260776#issuecomment-1760410511
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a ripgrep for `substituteStream\(\): WARNING` in build logs I dumped from hydra: https://gist.github.com/pbsds/93bfc2d964e8f85e26af3e0f0c76fb17

Fixes #248565
