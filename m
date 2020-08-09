From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: support building on darwin
Date: Sun, 09 Aug 2020 21:42:33 +0000
Message-ID: <94873.c671104495@nixpkgs.nixlore.dev>
In-Reply-To: <94873@nixpkgs.nixlore.dev>
References: <94873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94873#issuecomment-671104495
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ludovicc unfortunately, the version issue seems to be pre-existing and I don't know enough about how `go` works to get what seems to be [some linker flags](https://github.com/minio/minio/blob/36d36fab0bfeb0e91099e852408d0e1ac2e06440/buildscripts/gen-ldflags.go#L29) passed in properly. Do you have any advice here?
