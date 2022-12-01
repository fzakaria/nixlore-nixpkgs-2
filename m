From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Thu, 01 Dec 2022 14:41:12 +0000
Message-ID: <164235.c1333867813@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1333867813
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh no... more `ensure*` options... This leads to configuration files which don't match the actual configuration of a machine, doesn't it? NixOS machines which are difficult to reason about aren't very good NixOS machines...

While I agree with you, I feel like this should be end-user responsibility to choose or not, this compromise.

Bootstrapping many MinIO resources is very annoying and require to use their ugly GUI, I am very interested into having something like this.
