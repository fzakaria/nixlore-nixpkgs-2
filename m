From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Mon, 21 Sep 2020 09:50:55 +0000
Message-ID: <98316.rc491918263@nixpkgs.nixlore.dev>
In-Reply-To: <98316.patch.719892a69a30@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev> <98316.patch.719892a69a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r491918263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/drop-inheritable.patch b/pkgs/desktops/gnome-3/core/mutter/drop-inheritable.patch
> @@ -102,18 +102,18 @@ index 7f4f666d2..b27968f13 100644
> [...]
> ++
>  +#ifdef HAVE_LIBCAPNG
> -+  capng_clear(CAPNG_SELECT_BOTH);
> -+  capng_update(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_SYS_NICE);
> -+  capng_apply(CAPNG_SELECT_BOTH);
> ++    capng_clear(CAPNG_SELECT_BOTH);
> ++    capng_update(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_SYS_NICE);
> ++    capng_apply(CAPNG_SELECT_BOTH);

Why reindented?
