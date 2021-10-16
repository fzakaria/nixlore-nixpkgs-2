From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.76.1 -> 7.79.1
Date: Sat, 16 Oct 2021 01:30:26 +0000
Message-ID: <141829.rc730190855@nixpkgs.nixlore.dev>
In-Reply-To: <141829.patch.f651d617a65a@nixpkgs.nixlore.dev>
References: <141829@nixpkgs.nixlore.dev> <141829.patch.f651d617a65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141829#discussion_r730190855
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -43,21 +43,29 @@ assert gssSupport -> libkrb5 != null;
> [...]
>      ./CVE-2021-22945.patch
> +||||||| parent of 17158659f1e (curl: 7.76.1 -> 7.79.1)
> +    ./CVE-2021-22897.patch
> +    ./CVE-2021-22898.patch
> +    ./CVE-2021-22901.patch
> +=======
> +    ./7.79.1-darwin-no-systemconfiguration.patch
> +>>>>>>> 17158659f1e (curl: 7.76.1 -> 7.79.1)

Incomplete rebase?
