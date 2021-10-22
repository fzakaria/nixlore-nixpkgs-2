From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-slinger: 2.7 -> 3.1
Date: Fri, 22 Oct 2021 17:47:59 +0000
Message-ID: <142579.rc734736365@nixpkgs.nixlore.dev>
In-Reply-To: <142579.patch.750f9aaac938@nixpkgs.nixlore.dev>
References: <142579@nixpkgs.nixlore.dev> <142579.patch.750f9aaac938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142579#discussion_r734736365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hash-slinger/default.nix b/pkgs/tools/security/hash-slinger/default.nix
> @@ -1,45 +1,63 @@
> [...]
>      substituteInPlace Makefile \
>        --replace "$(DESTDIR)/usr" "$out"
>      substituteInPlace ipseckey \
>        --replace "/usr/sbin/ipsec" "${libreswan}/sbin/ipsec"
>      substituteInPlace tlsa \
> -      --replace "/var/lib/unbound/root" "${pythonPackages.pyunbound}/etc/pyunbound/root"
> +      --replace "/var/lib/unbound/root" "${python3.pkgs.pyunbound}/etc/pyunbound/root"
>      patchShebangs *

Which files exactly need patching?
