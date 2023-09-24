From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Soju: various refactors
Date: Sun, 24 Sep 2023 11:34:01 +0000
Message-ID: <256974.c1732550840@nixpkgs.nixlore.dev>
In-Reply-To: <256974@nixpkgs.nixlore.dev>
References: <256974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256974#issuecomment-1732550840
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask why? When soju upstream adds some new command in a future release, we will miss that too. At keast if update doesn't consider that (which will probably happen, even more when the update is done by the bot)

On 24 September 2023 13:26:15 CEST, Azat Bahawi ***@***.***> wrote:
>@azahi requested changes on this pull request.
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
>Please add `cmd/sojudb` and `contrib/migrate-logs` here instead of deleting this attribute.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/256974#pullrequestreview-1641039277
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
