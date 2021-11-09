From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfk8s & minio-certgen: add myself as maintainer
Date: Tue, 09 Nov 2021 23:55:13 +0000
Message-ID: <145284.rc746140646@nixpkgs.nixlore.dev>
In-Reply-To: <145284.rc746140319@nixpkgs.nixlore.dev>
References: <145284@nixpkgs.nixlore.dev> <145284.rc746140319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145284#discussion_r746140646
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/minio-certgen/default.nix b/pkgs/tools/security/minio-certgen/default.nix
> @@ -17,6 +17,6 @@ buildGoModule rec {
>      description = "A simple Minio tool to generate self-signed certificates, and provides SAN certificates with DNS and IP entries";
>      downloadPage = "https://github.com/minio/certgen";
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ brynasdev000 ];

Gonna do a quick rebase here. Github editor does not like me lol
