From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltachat-desktop: unstable-2021-08-04 -> 1.21.0
Date: Thu, 09 Sep 2021 09:35:31 +0000
Message-ID: <137144.rc705160354@nixpkgs.nixlore.dev>
In-Reply-To: <137144.patch.143bf54f188b@nixpkgs.nixlore.dev>
References: <137144@nixpkgs.nixlore.dev> <137144.patch.143bf54f188b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137144#discussion_r705160354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -52,7 +38,7 @@ in nodePackages.deltachat-desktop.override rec {
>    ];
>  
>    buildInputs = [
> -    libdeltachat'
> +    libdeltachat

Ah, got it. we use it from somewhere else.
