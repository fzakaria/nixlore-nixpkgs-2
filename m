From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] konf: init at 0.2.0
Date: Mon, 12 Sep 2022 08:35:19 +0000
Message-ID: <190760.c1243399440@nixpkgs.nixlore.dev>
In-Reply-To: <190760@nixpkgs.nixlore.dev>
References: <190760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190760#issuecomment-1243399440
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I would advise you not to change the upstream name where possible. We probably should go with `konf-go` instead of `konf`.

Picking `konf` instead of `konf-go` was intentional.
Konf consists of a Go binary, which is referred to as `konf-go`, and a corresponding shell wrapper, which is essentially the shell function `konf`.
The Go binary is not intended to be invoked directly, only through the particular shell function.
I guess the name `konf-go` was therefore only introduced to differentiate the shell function from the binary.

However, in this Nix package konf should be eventually bundled completely, covering both the Go binary and the shell function.
I would consider the integration of the latter as a follow-up issue.

Therefore, I am convinced that konf suits as the name the best.
If there are any doubts or background information lacking, I am happy to reach out to the author of the upstream project.
