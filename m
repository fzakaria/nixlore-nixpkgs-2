From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 18:24:29 +0000
Message-ID: <259039.r1658240600@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#pullrequestreview-1658240600
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is reasonable, even without the current exposure. The size difference likely doesn't matter for machines that are able to run NixOS and having less (runtime) dependencies for these things is always nice.

Given that there are already NixOS musl users I am not even concerned this might break use cases.

The thing that is a bit of an unknown to me are unknowns in terms of musl process setups etc.. Not sure if we might be opening up another hole by going this route but the code looks straight forward and I'd consider it a musl bug if we did.

Reviewed-by: andir <andir@users.noreply.github.com>
