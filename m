From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Thu, 01 Dec 2022 16:16:42 +0000
Message-ID: <164235.c1334015360@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1334015360
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius it sounds like you're looking for a solution more like [terraform](https://registry.terraform.io/providers/refaktory/minio/latest/docs), not NixOS... The two can go well together. Let's not mix them up.

While it's true that Terraform providers or *NixOps providers* might do a better job at this, there is no reason we cannot have *weaker* solutions in NixOS as we already have `ensure*` options for PostgreSQL and all.

The only reason for why I would say this PR would be a bad idea is, if it rots and never get maintained, breaking things at some point.
When this happens, we can remove / deprecate this, in my opinion.
