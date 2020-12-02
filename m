From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: allow to be built on remote builder
Date: Wed, 02 Dec 2020 11:50:53 +0000
Message-ID: <105675.c737181936@nixpkgs.nixlore.dev>
In-Reply-To: <105675@nixpkgs.nixlore.dev>
References: <105675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105675#issuecomment-737181936
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure this change is required at all. I've been remote building kernels for my aarch64 machines for a while now. The build machine doesn't have the binfmt setup so whenever it has to build aarch64 derivations it does so on a remote machine.

What error did you run into without this change and how did you setup the remote builders?
