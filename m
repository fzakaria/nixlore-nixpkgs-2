From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-secrets: 3.5.0 -> 3.6.1
Date: Mon, 12 Apr 2021 19:34:08 +0000
Message-ID: <119257.r633897083@nixpkgs.nixlore.dev>
In-Reply-To: <119257@nixpkgs.nixlore.dev>
References: <119257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119257#pullrequestreview-633897083
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Should it also install hashicorp-vault? Or even include sops? The changelog v3.6.0 implies that it's compatible with either, maybe add them as an argument to ``helm-secrets``? E.g. ``withSops ? true, withHashicorpVault? true,``
* [x] Nothing builds via ``nix-review`` on x86-64-linux: Not sure of exact attribute path to use.

```
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/119257
```
