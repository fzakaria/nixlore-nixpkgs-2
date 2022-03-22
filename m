From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fq: 0.0.4 -> 0.0.6
Date: Tue, 22 Mar 2022 05:42:12 +0000
Message-ID: <165213.c1074748224@nixpkgs.nixlore.dev>
In-Reply-To: <165213@nixpkgs.nixlore.dev>
References: <165213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165213#issuecomment-1074748224
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wader build failure with log

```
Building subPackage ./dev
text/template/parse
text/template
github.com/wader/fq/dev
# github.com/wader/fq/dev
dev/tmpl.go:36:6: main redeclared in this block
        /private/tmp/nix-build-fq-0.0.6.drv-0/source/dev/fuzzbytes.go:12:6: previous declaration
```
