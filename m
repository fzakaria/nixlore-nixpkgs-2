From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: deduplicate by using haskellPackages
Date: Thu, 22 Apr 2021 16:57:43 +0000
Message-ID: <120237.c825020973@nixpkgs.nixlore.dev>
In-Reply-To: <120237@nixpkgs.nixlore.dev>
References: <120237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120237#issuecomment-825020973
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not near a computer ATM, so I can't test this but I think it should be fine. I don't think wstunnel was on hackage when I packaged it originally.

Can you make please make it `wstunnel = haskellPackages.wstunnel` instead of an error, though?

Henri Menke ***@***.***> schreef op 22 april 2021 18:27:31 CEST:
***@***.***
>
>-- 
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/120237#issuecomment-824992752
