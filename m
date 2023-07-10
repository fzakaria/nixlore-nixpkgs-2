From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_24: init at 24.0.5
Date: Mon, 10 Jul 2023 10:00:37 +0000
Message-ID: <225309.c1628629508@nixpkgs.nixlore.dev>
In-Reply-To: <225309@nixpkgs.nixlore.dev>
References: <225309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225309#issuecomment-1628629508
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only the man generation part is a problem and require use to add glibc right ?

No. If you try to remove it, you'll see linker complaining about missing `-lc -lresolv` etc.
