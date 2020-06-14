From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: initialRamdiskSecretAppender does not respect boot.initrd.compressor
Date: Sun, 14 Jun 2020 14:47:19 +0000
Message-ID: <90352.c643776693@nixpkgs.nixlore.dev>
In-Reply-To: <90352@nixpkgs.nixlore.dev>
References: <90352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90352#issuecomment-643776693
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gzip should be replaced by `${config.boot.initrd.compressor}` in this line.
