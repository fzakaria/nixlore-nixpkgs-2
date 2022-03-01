From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: refactor
Date: Tue, 01 Mar 2022 17:16:54 +0000
Message-ID: <162227.rc816980748@nixpkgs.nixlore.dev>
In-Reply-To: <162227.rc816975513@nixpkgs.nixlore.dev>
References: <162227@nixpkgs.nixlore.dev> <162227.rc816975513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162227#discussion_r816980748
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packet/default.nix b/pkgs/development/tools/packet/default.nix
> @@ -1,25 +1,25 @@
> [...]
>  
> -  src = fetchgit {
> +  src = fetchFromGitHub {
> +    owner = "ebsarr";
> +    repo = "packet";
>      rev = "v${version}";
> -    url = "https://github.com/ebsarr/packet";
>      sha256 = "18n8f2rlab4icb28k1b9gnh30zy382v792x07fmcdqq4nkw6wvwf";

no need to update it, but I recalculated it to the sri-form.
