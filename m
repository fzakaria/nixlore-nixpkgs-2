From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.18.150 -> 1.18.185
Date: Tue, 08 Dec 2020 04:32:27 +0000
Message-ID: <104816.rc538027079@nixpkgs.nixlore.dev>
In-Reply-To: <104816.r546737568@nixpkgs.nixlore.dev>
References: <104816@nixpkgs.nixlore.dev> <104816.r546737568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104816#discussion_r538027079
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
> @@ -38,7 +38,7 @@ in with py.pkgs; buildPythonApplication rec {
>      bcdoc
>      s3transfer
>      six
> -    colorama
> +    colorama043

I find it highly unlikely that it is incompatible with a different patch release version. Please test patching out the pinning first.
