From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network_cmds: depends on insecure libressl-3.4.3
Date: Mon, 03 Apr 2023 00:31:24 +0000
Message-ID: <223977.c1493486924@nixpkgs.nixlore.dev>
In-Reply-To: <223977@nixpkgs.nixlore.dev>
References: <223977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223977#issuecomment-1493486924
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On #macos:nixos.org I think we concluded if we drop support for unbound (and Apple has dropped support in latest network_cmds anyway), then it should build with `libressl`.
