From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: atomically create state directories with appropriate mode
Date: Sat, 01 May 2021 19:58:57 +0000
Message-ID: <121427.c830686233@nixpkgs.nixlore.dev>
In-Reply-To: <121427@nixpkgs.nixlore.dev>
References: <121427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121427#issuecomment-830686233
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not 100% sure this is an actual vulnerability, the statedir being
> 700, I'm not really sure how we could exploit this to extract secrets.

Only `copyKeys` was problematic.
EDIT: Never mind, it wasn't.
