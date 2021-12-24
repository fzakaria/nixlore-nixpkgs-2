From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-racket: init at 2021-12-11
Date: Fri, 24 Dec 2021 01:25:35 +0000
Message-ID: <131833.r839686600@nixpkgs.nixlore.dev>
In-Reply-To: <131833@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833#pullrequestreview-839686600
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```ShellSession
[nix-shell:~/.../nixpkgs-review/pr-131833-1]$ scheme
Chez Scheme Version 9.5.7.2
Copyright 1984-2021 Cisco Systems, Inc.

> (define (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))
> (fact 6)
720
```

Reviewed-by: siraben <siraben@users.noreply.github.com>
