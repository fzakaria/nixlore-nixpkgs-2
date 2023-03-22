From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 0.15.1 -> 0.16.0
Date: Wed, 22 Mar 2023 12:55:53 +0000
Message-ID: <222511.rc1144767177@nixpkgs.nixlore.dev>
In-Reply-To: <222511.rc1144762735@nixpkgs.nixlore.dev>
References: <222511@nixpkgs.nixlore.dev> <222511.rc1144762735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222511#discussion_r1144767177
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-update/default.nix b/pkgs/tools/package-management/nix-update/default.nix
> @@ -1,21 +1,21 @@
>  { lib
> -, buildPythonApplication
> +, python3
>  , fetchFromGitHub
>  , nix

Thanks, fixed.
