From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Sat, 11 Mar 2023 02:22:27 +0000
Message-ID: <219778.c1464796220@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1464796220
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> jaxlib-bin comes in handy since the builds are so simple and fast. So eg that makes it a lot easier to support more architectures and lets users more easily override to get different versions of jaxlib if necessary. The full jaxlib source builds are just so looooooong

Are there things the source build supports that the binary doesn't? I'm confused why we need both, I thought we had both as a workaround for some issue that prevented us from building from source, but it doesn't sound like it's a transitional thing. Do we still need both?
