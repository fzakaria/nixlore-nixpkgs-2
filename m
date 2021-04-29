From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jove: 4.17.3.6 -> 4.17.3.7
Date: Thu, 29 Apr 2021 01:05:41 +0000
Message-ID: <121034.rc622668412@nixpkgs.nixlore.dev>
In-Reply-To: <121034.patch.0bfa1a65384b@nixpkgs.nixlore.dev>
References: <121034@nixpkgs.nixlore.dev> <121034.patch.0bfa1a65384b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121034#discussion_r622668412
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jove/default.nix b/pkgs/applications/editors/jove/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "4.17.3.7";
>  
>    src = fetchFromGitHub {
>      owner = "jonmacs";
>      repo = "jove";
>      rev = version;
> -    sha256 = "sha256-uQRNKV06ipOHrOsvsceqIFGGlRv5qOQy18q0tFkR6Kg=";
> +    sha256 = "sha256-fD87FIWZlfJE2tVX+0QaiGGqu+tJFHheXe1guJR/Hxg=";

Incurring in the risk of being pedantic, I want to change it to the format `hash = "sha256-<sri>;`. Can the bot be changed to treat this case?
