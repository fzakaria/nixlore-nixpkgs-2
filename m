From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pappl: fix build
Date: Sat, 14 May 2022 15:52:28 +0000
Message-ID: <172779.rc872996183@nixpkgs.nixlore.dev>
In-Reply-To: <172779.rc872969359@nixpkgs.nixlore.dev>
References: <172779@nixpkgs.nixlore.dev> <172779.rc872969359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172779#discussion_r872996183
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
> @@ -21,6 +22,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-FsmR0fFb9bU9G3oUyJU1eDLcoZ6OQ2//TINlPrW6lU0=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/michaelrsweet/pappl/commit/7ec4ce4331b6637c54a37943269e05d15ff6dd47.patch";

Thanks for the suggestion, I should have done that in the first place. Ammended my commit with the change.
