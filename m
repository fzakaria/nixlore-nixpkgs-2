From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] find-tarballs.nix: Include patches
Date: Tue, 01 Nov 2022 03:56:52 +0000
Message-ID: <188626.rc1010049396@nixpkgs.nixlore.dev>
In-Reply-To: <188626.patch.f0e4074eea54@nixpkgs.nixlore.dev>
References: <188626@nixpkgs.nixlore.dev> <188626.patch.f0e4074eea54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188626#discussion_r1010049396
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/copy-tarballs.pl b/maintainers/scripts/copy-tarballs.pl
> @@ -189,6 +190,11 @@ sub uploadFile {
>              next;
>          }
>  
> +        if ($isPatch) {
> +            print STDERR "skipping $url (support for patches is missing)\n";

Basically a TODO?
