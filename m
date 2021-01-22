From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Fri, 22 Jan 2021 15:23:35 +0000
Message-ID: <110270.r574357957@nixpkgs.nixlore.dev>
In-Reply-To: <110270@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#pullrequestreview-574357957
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, there was another misunderstanding.  You squashed everything into a single commit with the message
```
nixos/nginx: add cgit sub-service
maintainers: add afix-space
```
but what I meant was to split it into two commits where the first one has the message `maintainers: add afix-space`and *only* contains the change to `maintainers/maintainer-list.nix` and the second one with the message `nixos/nginx: add cgit sub-service` contains everything else.  It's important that adding yourself as a maintainer comes *before* the other stuff in the history.  Otherwise the tests will fail, because they also check the metadata.
