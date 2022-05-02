From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetagger: 22.3.1 -> 22.4.2
Date: Mon, 02 May 2022 14:31:09 +0000
Message-ID: <171260.rc862896909@nixpkgs.nixlore.dev>
In-Reply-To: <171260.rc862890455@nixpkgs.nixlore.dev>
References: <171260@nixpkgs.nixlore.dev> <171260.rc862890455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171260#discussion_r862896909
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "22.4.2";
>  
>    src = fetchFromGitHub {
>      owner = "almarklein";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-pHogDjqXuoQp5afSnPvMPaKoBtPE6u3kMi87SzY5yoU=";
> +    rev = "refs/tags/v${version}";

The update script has been updated in https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8 to always use ref/tags/ for specifying rev.
