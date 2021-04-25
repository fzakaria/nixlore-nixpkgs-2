From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cache manual results only for pushes
Date: Sun, 25 Apr 2021 04:24:19 +0000
Message-ID: <120555.rc619747466@nixpkgs.nixlore.dev>
In-Reply-To: <120555.patch.a87ce69bcc25@nixpkgs.nixlore.dev>
References: <120555@nixpkgs.nixlore.dev> <120555.patch.a87ce69bcc25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120555#discussion_r619747466
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
> @@ -1,9 +1,8 @@
>  name: "Build NixOS manual"
>  
> -permissions: read-all
> -
>  on:
> -  pull_request_target:
> +  push:

Maybe we only want to run this on master branch than.
