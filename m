From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: add debug versions
Date: Fri, 13 Nov 2020 00:16:57 +0000
Message-ID: <103287.c726421720@nixpkgs.nixlore.dev>
In-Reply-To: <103287@nixpkgs.nixlore.dev>
References: <103287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103287#issuecomment-726421720
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've attached more information below. I have checked my branch. I have tried building the normal postgres. It seems I still get the same error.

```
nixpkgs on  postgresql_add_debug
❯ nix-build . -A postgresql.debug
error: --- AttrPathNotFound -------------------------------------------------------------------------------------------------------------------------- nix-build
attribute 'debug' in selection path 'postgresql.debug' not found
nixpkgs on  postgresql_add_debug
❯ nix-build --version
nix-build (Nix) 3.0pre20200829_f156513
nixpkgs on  postgresql_add_debug
❯ nix-build . -A postgresql
/nix/store/cxrv523j6k4hr7ck5a5hagsk44a7n9yk-postgresql-11.9
```

It there is anything else that I might have forgotten, let me know. I can't think of anything though.

Perhaps it's something wrong with my environment only? I'm on macos, not sure if that should make a difference though.
