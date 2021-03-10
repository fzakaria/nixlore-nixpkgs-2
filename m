From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Wed, 10 Mar 2021 19:42:54 +0000
Message-ID: <115189.rc591819879@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.56563927c6a6@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.56563927c6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r591819879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -19,9 +19,11 @@ buildPythonApplication rec {
>      owner = "matrix-org";
>      repo = pname;
>      rev = version;
> -    sha256 = "0n86cdpw85qzlcr1ynvar0f0zbphmdz1jia9r75lmj07iw4r5hk9";
> +    sha256 = "sha256-2pFJnFQFF1kXtZ1IF87+mOzYt8NalNxBfk1xDno8e0Q=";
>    };
>  
> +  patches = [ ./update-matrix-nio.patch ];

Please use substituteInPlace instead.
