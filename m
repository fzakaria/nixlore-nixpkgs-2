From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3pystatus: 2019-06-10 -> 2020-07-14; fix desktop notifications
Date: Tue, 16 Jun 2020 07:26:24 +0000
Message-ID: <90456.rc440640222@nixpkgs.nixlore.dev>
In-Reply-To: <90456.rc440580102@nixpkgs.nixlore.dev>
References: <90456@nixpkgs.nixlore.dev> <90456.rc440580102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90456#discussion_r440640222
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/pystatus.nix b/pkgs/applications/window-managers/i3/pystatus.nix
> @@ -1,30 +1,46 @@
> [...]
> -  {
> +  src = fetchFromGitHub {
>      owner = "enkore";
>      repo = "i3pystatus";
> -    rev = "56ce08d0ff8d5d64950d6b588ebede35a95e0ce2";
> -    sha256 = "12938860jbcly1xwhd71jvy2dff28pwv9kqh6mab1859148bzmcg";
> +    rev = "dad5eb0c5c8a2ecd20c37ade4732586c6e53f44b";
> +    sha256 = "12938860jbcly1xwhd71jvy2dff28pwv9kqh6mab1859148bzmc0";

fixed.
