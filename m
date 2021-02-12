From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include support for rootless container and user creation in oci-containers
Date: Fri, 12 Feb 2021 21:39:09 +0000
Message-ID: <112902.c778469451@nixpkgs.nixlore.dev>
In-Reply-To: <112902@nixpkgs.nixlore.dev>
References: <112902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112902#issuecomment-778469451
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will try to run some tests here, are you okay with one user per container?

Couldn't we just run them with systemd's dynamicuser feature? It may be that this is not possible because of subuid/subgid requirements.

cc @saschagrunert
