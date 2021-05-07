From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 2.7.4 -> 2.7.5
Date: Fri, 07 May 2021 08:28:32 +0000
Message-ID: <121982.c834169860@nixpkgs.nixlore.dev>
In-Reply-To: <121982@nixpkgs.nixlore.dev>
References: <121982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121982#issuecomment-834169860
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built & tested locally with 

```shell
$ /nix/store/gb4ckl736r5zb7gj3yywmvf2dcl237sz-go-mockery-2.7.5/bin/mockery --inpackage --name Repository
07 May 21 10:27 CEST INF Starting mockery dry-run=false version=v0.0.0-dev
07 May 21 10:27 CEST INF Walking dry-run=false version=v0.0.0-dev
07 May 21 10:27 CEST INF Generating mock dry-run=false interface=Repository qualified-name=some_private_package/pkg/elasticsearch version=v0.0.0-dev
```

and works just fine.
