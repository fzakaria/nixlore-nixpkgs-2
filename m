From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include support for rootless container and user creation in oci-containers
Date: Fri, 12 Feb 2021 15:10:35 +0000
Message-ID: <112902.c778251801@nixpkgs.nixlore.dev>
In-Reply-To: <112902@nixpkgs.nixlore.dev>
References: <112902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112902#issuecomment-778251801
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I agree with the issue I don't think it's possible to do this in a way that's also compatible with the `docker` backend.

Perhaps, Docker 20.10 supports rootless mode, despite having some limitations it seems usable.
(https://docs.docker.com/engine/security/rootless/)

But would it be a problem to have this only for Podman?
