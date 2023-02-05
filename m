From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.bpf: disable kfunc test on aarch64
Date: Sun, 05 Feb 2023 23:26:18 +0000
Message-ID: <214485.c1418295591@nixpkgs.nixlore.dev>
In-Reply-To: <214485@nixpkgs.nixlore.dev>
References: <214485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214485#issuecomment-1418295591
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't depend on the host environment, that is true in general but I had hoped...

Here goes take 2; works for me on both archs and doesn't depend on host anymore:
@ofborg build nixosTests.bpf
