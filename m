From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: upgrade 0.3.3 -> 0.3.6
Date: Thu, 27 Jul 2023 21:44:21 +0000
Message-ID: <245344.c1654625709@nixpkgs.nixlore.dev>
In-Reply-To: <245344@nixpkgs.nixlore.dev>
References: <245344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245344#issuecomment-1654625709
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a Jupyter kernel, so it's meant to be used with expressions like the following to build a Jupyter notebook:

```nix
jupyter.override { definitions = { clojure = clojupyter.definition; }; }
```

It would be nice to expose something at the top level so that breakages like https://github.com/NixOS/nixpkgs/pull/245339 don't happen. Maybe a Jupyter notebook that includes all of the kernels by default?
