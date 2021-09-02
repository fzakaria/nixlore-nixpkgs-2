From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas: fix library id on darwin
Date: Thu, 02 Sep 2021 19:30:37 +0000
Message-ID: <135493.c911992000@nixpkgs.nixlore.dev>
In-Reply-To: <135493@nixpkgs.nixlore.dev>
References: <135493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135493#issuecomment-911992000
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl you missed `libcblas`:

https://github.com/NixOS/nixpkgs/blob/6666bdf0fbedcfe195fce304b04695006c43a9ee/pkgs/build-support/alternatives/blas/default.nix#L118
