From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Wed, 27 Apr 2022 06:55:46 +0000
Message-ID: <167025.c1110614931@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1110614931
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling both `libcontainer` based software such as `runc`/`podman` and NixOS containers have been broken for years (https://github.com/NixOS/nixpkgs/issues/77925) and is fixed by moving configuration/state directories.

This is addressed by https://github.com/NixOS/nixpkgs/pull/87268 which should go in 22.05.
