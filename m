From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Thu, 01 Dec 2022 12:10:36 +0000
Message-ID: <202526.c1333674070@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1333674070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should use nehalem instead of westmere, it's one instruction closer to x86-64-v2:

Good catch!

> Maybe we should update the bootstrap GCC instead?

Lets do that in a follow step. So far we do not know if this even work completely and bumping the bootstrap things is always a bit more involved.
