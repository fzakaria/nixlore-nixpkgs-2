From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Tue, 11 Jul 2023 08:29:52 +0000
Message-ID: <227145.c1630384889@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1630384889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experiments, I think that both `tensorflow-datasets` and `numpyro` might fail for the same reason which looks like a segfault in jax...
However, because there is no clear dump logs, I don't know why it happens.
