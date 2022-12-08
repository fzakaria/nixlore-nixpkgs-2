From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy-boto3-*: init at 1.26.0.post1
Date: Thu, 08 Dec 2022 19:45:34 +0000
Message-ID: <205103.c1343267958@nixpkgs.nixlore.dev>
In-Reply-To: <205103@nixpkgs.nixlore.dev>
References: <205103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205103#issuecomment-1343267958
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need a very good reason to add those 300+ packages because it is nice to have it does not cut it here.

OK, I've cut it down to just [the ones I'm using](https://github.com/linz/geostore/blob/a88250565928c7b61cc65065b6fd44f6e0aae9f8/pyproject.toml#L107), and which would help with [replacing poetry2nix with just Nix in that project](https://github.com/linz/geostore/issues/2423).

> Also generating nix code with bash is not doing nix justice. We can generate those packages in a subset from json file in a tiny fraction of the code proposed here.

I've removed the offending script.
