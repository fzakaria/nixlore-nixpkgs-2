From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: use python3 on darwin
Date: Fri, 29 Jan 2021 23:05:23 +0000
Message-ID: <111212.rc567141448@nixpkgs.nixlore.dev>
In-Reply-To: <111212.rc567133438@nixpkgs.nixlore.dev>
References: <111212@nixpkgs.nixlore.dev> <111212.rc567133438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111212#discussion_r567141448
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15555,7 +15555,7 @@ in
>    libxmp = callPackage ../development/libraries/libxmp { };
>  
>    libxslt = callPackage ../development/libraries/libxslt {
> -    python = if stdenv.isDarwin then python2 else python3;
> +    python = python3;

There's quite a few packages in a similar boat. Does it make sense to open a separate PR to do a sweep of them? Or should I just do this one here?
