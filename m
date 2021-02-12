From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include support for rootless container and user creation in oci-containers
Date: Fri, 12 Feb 2021 23:34:40 +0000
Message-ID: <112902.c778513148@nixpkgs.nixlore.dev>
In-Reply-To: <112902@nixpkgs.nixlore.dev>
References: <112902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112902#issuecomment-778513148
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I will try to run some tests here, are you okay with one user per container?
> 
> Couldn't we just run them with systemd's dynamicuser feature? It may be that this is not possible because of subuid/subgid requirements.
> 
> cc @saschagrunert

Hmm, thanks for the dose of knowledge, I didn't know about the dynamic user.

However I believe that at first it would not work for containers with volume, correct?

I imagine that we would have many *IDs in the equation.
