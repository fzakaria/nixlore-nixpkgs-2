From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39: backport patch to accomodate system library changes in Big Sur
Date: Mon, 22 Nov 2021 12:31:04 +0000
Message-ID: <146477.c975474955@nixpkgs.nixlore.dev>
In-Reply-To: <146477@nixpkgs.nixlore.dev>
References: <146477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146477#issuecomment-975474955
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: ca hash mismatch importing path '/nix/store/lfkj40ykgzy144wlpiwhr74la3sfb8c6-wheel-0.36.2-source';
         specified: sha256:1n1p7nzdylianwxz53h4n5hp1gcki4zvj3m2kcc1a8w1z99bclpj
         got:       sha256:1d3ah9nba7jmmld7qkn1zqlnizg5xzqshbblrbyzmyw9zick7vmk
```
Is your Nix store content-addressed? I can build these three packages on x86_64-darwin; I haven’t enabled that feature in my config.
