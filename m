From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Sun, 21 Nov 2021 16:15:36 +0000
Message-ID: <145194.c974847122@nixpkgs.nixlore.dev>
In-Reply-To: <145194@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#issuecomment-974847122
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi you can try `(define (fact n) (if (= n 0) 1 (* n (fact (- n 1))))) (fact 6)`
