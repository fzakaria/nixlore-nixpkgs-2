From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run pytest tests in parallel for dm-haiku, optax, tensorflow-datasets, flax
Date: Tue, 29 Mar 2022 23:33:01 +0000
Message-ID: <166163.c1082467378@nixpkgs.nixlore.dev>
In-Reply-To: <166163@nixpkgs.nixlore.dev>
References: <166163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166163#issuecomment-1082467378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may also add a setup hook to pytest-xdist that sets this, as long as it is possible to disable it again as well.

Yeah, really. This is often done wrong or forgotten.
