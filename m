From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: also install ocaml and findlib
Date: Mon, 19 Oct 2020 12:52:50 +0000
Message-ID: <101058.c712135264@nixpkgs.nixlore.dev>
In-Reply-To: <101058@nixpkgs.nixlore.dev>
References: <101058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101058#issuecomment-712135264
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure-size after:
```
$ nix path-info . -S coq
/nix/store/a8zxmd6fn0mbnp5lafikk78yryw4nlz4-coq-8.11.2	 1307429840
```

Before:
```
$ nix path-info . -S coq
/nix/store/xsjvvm0y8gswllhb6z8h4w366h0xfwq4-coq-8.11.2	 1307429136
```
