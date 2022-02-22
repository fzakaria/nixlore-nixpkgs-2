From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Tue, 22 Feb 2022 19:34:33 +0000
Message-ID: <149751.c1048142741@nixpkgs.nixlore.dev>
In-Reply-To: <149751@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#issuecomment-1048142741
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check correct usage of
> 
> ```
>  ++ lib.optionals condition [ listItem1 listItem2 ]
> ```
> 
> vs
> 
> ```
>  ++ lib.optional condition singleItem;
> ```

Thank you!, I fixed the use of `lib.optional`, i'm actually surprised it worked in my local testing the otherway!
