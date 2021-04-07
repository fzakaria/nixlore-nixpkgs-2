From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Wed, 07 Apr 2021 00:13:17 +0000
Message-ID: <97365.rc608256853@nixpkgs.nixlore.dev>
In-Reply-To: <97365.rc539608500@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.rc539608500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r608256853
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, iconConvTools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "protege";
> +  version = "5.5.0";
> +
> +  src = fetchzip {

Thank you for the review!
I didn't have time to try the maven packaging yet, however @JonathanReeve would like to start using the package using the current solution proposed by @mgttlinger .
Could we maybe merge this version if it's ok and refine upon it on the future?
