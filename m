From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: normcap
Date: Sun, 04 Sep 2022 20:20:21 +0000
Message-ID: <166228.c1236408676@nixpkgs.nixlore.dev>
In-Reply-To: <166228@nixpkgs.nixlore.dev>
References: <166228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166228#issuecomment-1236408676
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a poetry-based project, meaning you should set `format="pyproject"` and add `poetry-core` as a nativeBuildInput. If adding the python qt libraries is not sufficient, then try using the [hooks](https://nixos.org/manual/nixpkgs/stable/#qt-default-nix) for Qt applications.
