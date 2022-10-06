From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openapi-core: 0.14.2 -> 0.15.0
Date: Thu, 06 Oct 2022 22:06:41 +0000
Message-ID: <194236.r1133689077@nixpkgs.nixlore.dev>
In-Reply-To: <194236@nixpkgs.nixlore.dev>
References: <194236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194236#pullrequestreview-1133689077
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@erdnaxe I think these errors are of `jupyter_server`, not `jupyterlab_server`. The tests of the latter is simply [not compatible with openapi-core 1.5.0+](https://github.com/jupyterlab/jupyterlab_server/blob/v2.16.0rc0/pyproject.toml#L60).
