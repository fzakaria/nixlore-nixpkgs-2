From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: disable tests which fail in sandbox
Date: Sun, 14 Mar 2021 15:17:50 +0000
Message-ID: <116241.c798925275@nixpkgs.nixlore.dev>
In-Reply-To: <116241@nixpkgs.nixlore.dev>
References: <116241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116241#issuecomment-798925275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is broken for hydra but when building it on my machine it is broken. I needed to rebuild the full stdenv for testing futile coreutils stdenv and this prevented me from doing that.
