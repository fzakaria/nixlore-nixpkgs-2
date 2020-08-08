From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: add patch so include files can be found by dependent packages
Date: Sat, 08 Aug 2020 18:36:01 +0000
Message-ID: <94875.c670960091@nixpkgs.nixlore.dev>
In-Reply-To: <94875@nixpkgs.nixlore.dev>
References: <94875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94875#issuecomment-670960091
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does your commit give me `cgal-4.14.2`?

```
nix-repl> ((import (fetchTarball https://github.com/matthuszagh/nixpkgs/archive/dd25bb756a305df1b0476ad192446135cbc3fe61.tar.gz) {}).cgal)               
«derivation /nix/store/536gxaa45zqkkahfzh0lkm8n19k4yr7l-cgal-4.14.2.drv»
```
