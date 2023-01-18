From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.graph-theory-plannar: init at 0.9.1
Date: Wed, 18 Jan 2023 16:30:45 +0000
Message-ID: <211137.c1387353990@nixpkgs.nixlore.dev>
In-Reply-To: <211137@nixpkgs.nixlore.dev>
References: <211137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211137#issuecomment-1387353990
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CohenCyril the OPAM package reads
```
  ["sh" "-exc" "cat _CoqProject.wagner >>_CoqProject"]
    {coq-fourcolor:installed}
```
how is that handled here ?

It would also be nice if this could work when overriding version to master (graph theory is now compiled with dune).
