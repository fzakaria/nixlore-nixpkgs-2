From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network_cmds: depends on insecure libressl-3.4.3
Date: Mon, 03 Apr 2023 00:05:53 +0000
Message-ID: <223977.c1493476078@nixpkgs.nixlore.dev>
In-Reply-To: <223977@nixpkgs.nixlore.dev>
References: <223977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223977#issuecomment-1493476078
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been told that the problem is actually with network_cmds, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix#L6

I was also told that just replacing this  with `libressl` doesn't work.

CC: @matthewbauer
