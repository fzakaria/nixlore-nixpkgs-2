From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Tue, 10 Aug 2021 09:44:38 +0000
Message-ID: <91084.c895887097@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-895887097
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the replies everyone. There's a lot for me to look at.

It does *appear* that OCI is the best-bet for longer-term compatibility and that Docker is now using https://github.com/distribution/distribution/blob/main/docs/spec/manifest-v2-2.md
which is very similar to OCI from what I can gather
https://github.com/opencontainers/image-spec/blob/main/media-types.md#compatibility-matrix

@purcell I think `ociTools` seems like it isn't really solving the same problem. It seems to build quite a minimal single layer image. It also seems to be the older format and not schemaVersion 2.
