From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.2.3 -> 6.3.0
Date: Mon, 14 Nov 2022 23:41:32 +0000
Message-ID: <201185.rc1022172425@nixpkgs.nixlore.dev>
In-Reply-To: <201185.patch.f8a32e2df432@nixpkgs.nixlore.dev>
References: <201185@nixpkgs.nixlore.dev> <201185.patch.f8a32e2df432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201185#discussion_r1022172425
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -149,16 +149,17 @@ let
> [...]
>      test-hghave.t
>  
>      # Python 3.10-3.12 deprecation warning: asyncore
>      # https://bz.mercurial-scm.org/show_bug.cgi?id=6727
>      test-patchbomb-tls.t
> +
> +    # Test broken with recent versions of git due to default policy change
> +    # https://foss.heptapod.net/mercurial/mercurial-devel/-/merge_requests/302

I love that we're very good at finding these failures, hah.
