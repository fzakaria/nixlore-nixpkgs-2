From: "saharshbhansali" <saharshbhansali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kind.sigs.k8s.io do not work properly with rootless containers
Date: Sun, 31 May 2026 09:25:32 +0000
Message-ID: <214343.c4586289873@nixpkgs.nixlore.dev>
In-Reply-To: <214343@nixpkgs.nixlore.dev>
References: <214343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214343#issuecomment-4586289873
X-GitHub-Login: saharshbhansali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing the same issue. 

I've looked at the [documentation for working with rootless containers](https://kind.sigs.k8s.io/docs/user/rootless/) as well, and those steps have also failed.

For now, running `KIND_EXPERIMENTAL_PROVIDER=podman kind create cluster` gets it to work with `podman` instead of `docker`.
