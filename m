From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmark3: 4.16717 -> 4.17140
Date: Wed, 13 Sep 2023 12:28:05 +0000
Message-ID: <254874.rc1324435957@nixpkgs.nixlore.dev>
In-Reply-To: <254874.rc1323891169@nixpkgs.nixlore.dev>
References: <254874@nixpkgs.nixlore.dev> <254874.rc1323891169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254874#discussion_r1324435957
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/proxmark3/default.nix b/pkgs/tools/security/proxmark3/default.nix
> @@ -24,13 +25,13 @@
> [...]
> +  version = "4.17140";
>  
>    src = fetchFromGitHub {
>      owner = "RfidResearchGroup";
>      repo = "proxmark3";
>      rev = "v${version}";
> -    sha256 = "sha256-rkfVgT+9fqlWvUXzLH28Nzd8HldJnU+IZz8conY8Mis=";
> +    sha256 = "sha256-l66syIpTM4P0733eJKEjnEYHvQlIc7KKxXLcc7XBnHE=";

fixed.
