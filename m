From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.11] redpanda: 22.3.1 -> 22.3.14
Date: Sun, 02 Apr 2023 20:38:22 +0000
Message-ID: <224388.c1493434968@nixpkgs.nixlore.dev>
In-Reply-To: <224388@nixpkgs.nixlore.dev>
References: <224388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224388#issuecomment-1493434968
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `patchelf: cannot find section '.interp'. The input file is most likely statically linked`

Looks like I need to remove the patchelf command.
