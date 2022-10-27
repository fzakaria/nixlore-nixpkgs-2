From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: 1.3.2 -> 1.4.0
Date: Thu, 27 Oct 2022 11:59:09 +0000
Message-ID: <198021.rc1006778462@nixpkgs.nixlore.dev>
In-Reply-To: <198021.rc1006566377@nixpkgs.nixlore.dev>
References: <198021@nixpkgs.nixlore.dev> <198021.rc1006566377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198021#discussion_r1006778462
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
> @@ -4,11 +4,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mosh";
> -  version = "1.3.2";
> +  version = "1.4.0";
>  
>    src = fetchurl {

No I just went with the principle of minimum changes to submit the patch. 😁
In general, on nixpkgs, is `fetchFromGitHub` preferred? If so, why? I have no opinions on this, I'm just interested in what's considered the golden standard.
