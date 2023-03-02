From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gitea: keep calling the file itself evaluatable
Date: Thu, 02 Mar 2023 17:26:21 +0000
Message-ID: <219203.c1452243878@nixpkgs.nixlore.dev>
In-Reply-To: <219203@nixpkgs.nixlore.dev>
References: <219203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219203#issuecomment-1452243878
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit confused as to why.
Why do you need `nix-build nixos/tests/gitea.nix`?
Can't you just use `nix-build -A nixosTests.gitea` instead?
