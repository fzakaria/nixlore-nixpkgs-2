From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 1.4.0 -> 1.4.2
Date: Tue, 06 Sep 2022 07:56:35 +0000
Message-ID: <189712.c1237791234@nixpkgs.nixlore.dev>
In-Reply-To: <189712@nixpkgs.nixlore.dev>
References: <189712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189712#issuecomment-1237791234
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it [fails](https://logs.nix.ci/?key=nixos/nixpkgs.189712&attempt_id=8f6682bb-e225-4fba-9d3a-46e027a03680) on aarch64-linux because the `` header is missing. People already hit this bug in #178258. Should I mark aarch64-linux as broken?
