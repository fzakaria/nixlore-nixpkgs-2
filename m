From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: make work on darwin
Date: Fri, 28 Jan 2022 13:32:41 +0000
Message-ID: <157134.c1024230010@nixpkgs.nixlore.dev>
In-Reply-To: <157134@nixpkgs.nixlore.dev>
References: <157134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157134#issuecomment-1024230010
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  But we neither mark the package as broken nor remove darwin from its supported platforms?

`podman` can still be used as a remote, it's only `podman machine` (which by having the wrapper implies that we support it) that is broken.
