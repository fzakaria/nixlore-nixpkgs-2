From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: should only warn about KVM on Linux
Date: Wed, 08 Dec 2021 00:02:57 +0000
Message-ID: <148305.c988358245@nixpkgs.nixlore.dev>
In-Reply-To: <148305@nixpkgs.nixlore.dev>
References: <148305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148305#issuecomment-988358245
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to not add the makeWrapper --run at all when !stdenv.isLinux — otherwise we're running a script we know ahead of time will do nothing.
