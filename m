From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cache manual results only for pushes
Date: Sat, 24 Apr 2021 17:40:55 +0000
Message-ID: <120555.rc619687473@nixpkgs.nixlore.dev>
In-Reply-To: <120555.patch.a87ce69bcc25@nixpkgs.nixlore.dev>
References: <120555@nixpkgs.nixlore.dev> <120555.patch.a87ce69bcc25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120555#discussion_r619687473
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
> @@ -1,9 +1,8 @@
>  name: "Build Nixpkgs manual"
>  
> -permissions: read-all
> -

Let's keep this too.
