From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telegraph: 2.1.0 -> 2.2.0
Date: Thu, 27 Oct 2022 04:59:10 +0000
Message-ID: <197990.rc1006403504@nixpkgs.nixlore.dev>
In-Reply-To: <197990.patch.bc7ebd095e4f@nixpkgs.nixlore.dev>
References: <197990@nixpkgs.nixlore.dev> <197990.patch.bc7ebd095e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197990#discussion_r1006403504
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
> @@ -9,14 +9,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      repo = "telegraph";
>      owner = "python273";
> -    sha256 = "ChlQJu4kHkXUf4gOtW5HS+ThP3eQL7LsyANeS/10pLo=";
> -    rev = "da629de7c00c3b8b0c7ab8ef4bf23caf419a3c6c";
> +    sha256 = "xARX8lSOftNVYY4InR5vU4OiguCJJJZv/W76G9eLgNY=";
> +    rev = "c1d7fe015c8945744583e145fcfa207652599546";

Is there a reason you're not using the `v2.2.0` tag for this (which is the same commit)?
