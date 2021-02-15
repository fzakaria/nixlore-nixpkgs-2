From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: 7.9 -> 8.0
Date: Mon, 15 Feb 2021 00:18:06 +0000
Message-ID: <113128.c778868031@nixpkgs.nixlore.dev>
In-Reply-To: <113128@nixpkgs.nixlore.dev>
References: <113128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113128#issuecomment-778868031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My c is terrible but I think we can just patch https://github.com/racket/racket/blob/master/racket/src/cs/c/main.c#L434 from ``  char *exec_file = argv[0], *run_file = NULL;`` to ``  char *exec_file = "mzscheme", *run_file = NULL;``
