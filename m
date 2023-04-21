From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.{facile,nonstd}:_disable_for_OCam?= =?utf-8?q?l_=E2=89=A5_5.0?=
Date: Fri, 21 Apr 2023 23:38:35 +0000
Message-ID: <227197.c1518424053@nixpkgs.nixlore.dev>
In-Reply-To: <227197@nixpkgs.nixlore.dev>
References: <227197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227197#issuecomment-1518424053
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They just need:

```
    postPatch = "echo '(lang dune 2.0)' > dune-project";
```
