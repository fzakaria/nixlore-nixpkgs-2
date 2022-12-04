From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightningcss: 1.17.0 -> 1.17.1
Date: Sun, 04 Dec 2022 13:27:44 +0000
Message-ID: <204416.c1336411895@nixpkgs.nixlore.dev>
In-Reply-To: <204416@nixpkgs.nixlore.dev>
References: <204416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204416#issuecomment-1336411895
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh-session
$ curl 'https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/204416.patch' | git apply -v
$ nix-build -A lightningcss
$ result/bin/lightningcss --version | cut -d ' ' -f2
1.0.0-alpha.38
```

This built fine
