From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: support building on darwin
Date: Mon, 10 Aug 2020 21:43:24 +0000
Message-ID: <94873.c671604945@nixpkgs.nixlore.dev>
In-Reply-To: <94873@nixpkgs.nixlore.dev>
References: <94873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94873#issuecomment-671604945
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, one last remark: @afontaine you added the flag -tags=kqueue, but I can see also -trimpath being used. Is that relevant to this build? Those flags also seem to be used for all architectures if I understand well goreleaser config.

https://github.com/minio/minio/blob/73890f31af5f1247c1f5b8131f136d1045d6b5f6/.goreleaser.yml#L67
https://github.com/minio/minio/blob/36d36fab0bfeb0e91099e852408d0e1ac2e06440/Makefile#L61
