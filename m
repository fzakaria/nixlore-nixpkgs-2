From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-secrets: 3.5.0 -> 3.6.1
Date: Mon, 12 Apr 2021 20:55:55 +0000
Message-ID: <119257.r633958499@nixpkgs.nixlore.dev>
In-Reply-To: <119257@nixpkgs.nixlore.dev>
References: <119257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119257#pullrequestreview-633958499
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commit LGTM
* [x] Builds via nix-review:

```
[nix-shell:~/.cache/nixpkgs-review/pr-119257-1/nixpkgs]$ nix-build -A kubernetes-helmPlugins.helm-secrets
...
/nix/store/cxn01dzksd4qp5snr2c1r9hl5razynbl-helm-secrets-3.6.1
```
Not sure how to test further.

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
