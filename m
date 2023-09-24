From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Soju: various refactors
Date: Sun, 24 Sep 2023 09:18:08 +0000
Message-ID: <256974.c1732528379@nixpkgs.nixlore.dev>
In-Reply-To: <256974@nixpkgs.nixlore.dev>
References: <256974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256974#issuecomment-1732528379
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only that, it prevebts `cmd/sojudb` from getting built, wich is necessary to initialize the db.

On 24 September 2023 09:48:25 CEST, malte-v ***@***.***> wrote:
>@malte-v commented on this pull request.
>
>
>
>> @@ -18,13 +18,6 @@ buildGoModule rec {
> 
>   vendorHash = "sha256-iT/QMm6RM6kvw69Az+aLTtBuaCX7ELAiYlj5wXAtBd4=";
> 
>-  subPackages = [
>-    "cmd/soju"
>-    "cmd/sojuctl"
>-    "contrib/migrate-db"
>-    "contrib/znc-import"
>-  ];
>-
>
>is this superfluous?
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/256974#pullrequestreview-1641016714
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
