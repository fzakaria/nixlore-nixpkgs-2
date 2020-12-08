From: "bjpbakker" <bjpbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: prevent duplicate path entries
Date: Tue, 08 Dec 2020 08:04:18 +0000
Message-ID: <104665.c740454645@nixpkgs.nixlore.dev>
In-Reply-To: <104665@nixpkgs.nixlore.dev>
References: <104665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104665#issuecomment-740454645
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I parse this correctly, this will make `--prefix` no-op too, when the value is already in the variable.

Yes that's correct.

I don't see any good way to solve that automatically. However I could preserve the existing behavior of prefixing when the value is already in the variable. Albeit at the cost of more crazy bash in the wrappers, as we'd then have to rewrite the variables completely.

> And, thanks to bash, the code is even less legible than before crying_cat_face

Sadly so
