From: "edwardw" <edwardw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse: `ParquetMetadata` format is missing
Date: Wed, 23 Aug 2023 21:28:17 +0000
Message-ID: <248596.c1690665337@nixpkgs.nixlore.dev>
In-Reply-To: <248596@nixpkgs.nixlore.dev>
References: <248596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248596#issuecomment-1690665337
X-GitHub-Login: edwardw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mystery solve then. The versioning scheme of Clickhouse is misleading here, lts version `23.3.*` is actually `22.3` in term of the source code branch.

Thanks.
