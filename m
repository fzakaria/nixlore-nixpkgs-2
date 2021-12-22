From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks2 - 2.8.4 -> 2.9.4
Date: Wed, 22 Dec 2021 18:23:14 +0000
Message-ID: <147606.rc774084529@nixpkgs.nixlore.dev>
In-Reply-To: <147606.patch.5750281892f2@nixpkgs.nixlore.dev>
References: <147606@nixpkgs.nixlore.dev> <147606.patch.5750281892f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147606#discussion_r774084529
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/udisks/fix-paths.patch b/pkgs/os-specific/linux/udisks/fix-paths.patch
> @@ -41,18 +65,11 @@
>   # vim: dict+=/usr/share/beakerlib/dictionary.vim cpt=.,w,b,u,t,i,k
>   # ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   #
> +diff --git a/src/tests/integration-test b/src/tests/integration-test
> +index 4499a6a9..8b711f95 100755
>  --- a/src/tests/integration-test
>  +++ b/src/tests/integration-test
> -@@ -414,7 +414,7 @@

Why was this hunk removed? It still seems to apply.
