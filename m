From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Mon, 22 Aug 2022 08:50:30 +0000
Message-ID: <170534.c1222050453@nixpkgs.nixlore.dev>
In-Reply-To: <170534@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#issuecomment-1222050453
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @happysalada, thanks for the warm welcome.
I can verify that the updated version builds and works (at my x86_64-linux machine).

Although following warning occurs during rust compilation

```
[...]
   Compiling meilisearch-http v0.28.1 (/build/source/meilisearch-http)
warning: vergen: could not find repository from '/build/source/meilisearch-http'; class=Repository (6); code=NotFound (-3)
   Compiling lindera v0.13.5
[...]
```
