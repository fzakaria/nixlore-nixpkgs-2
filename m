From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 2.15.0 -> 2.16.0
Date: Thu, 29 Dec 2022 11:55:17 +0000
Message-ID: <207350.r1232430698@nixpkgs.nixlore.dev>
In-Reply-To: <207350@nixpkgs.nixlore.dev>
References: <207350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207350#pullrequestreview-1232430698
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I should really add some tests to this package.

Tested with 

```shell
$ nix-build -A go-mockery https://github.com/r-ryantm/nixpkgs/archive/fea7b55614c3a68883731739289d6260dcd12c14.tar.gz
$ ~/private/result/bin/mockery --name=SomeWorkInterface --dir pkg/work_stuff/work_package
$ cat mocks/SomeWorkInterface.go
```

Works 👍🏻

Reviewed-by: cideM <cideM@users.noreply.github.com>
