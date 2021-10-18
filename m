From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: added variant with Wayland support (Ozone flags)
Date: Mon, 18 Oct 2021 21:26:25 +0000
Message-ID: <142042.rc731328363@nixpkgs.nixlore.dev>
In-Reply-To: <142042.rc731316394@nixpkgs.nixlore.dev>
References: <142042@nixpkgs.nixlore.dev> <142042.rc731316394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142042#discussion_r731328363
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9242,6 +9242,10 @@ with pkgs;
>  
>    signal-desktop = callPackage ../applications/networking/instant-messengers/signal-desktop { };
>  
> +  signal-desktop-wayland = signal-desktop.override {

I mostly just followed the example of `element-desktop` and some other packages as you said... the `config.wayland` option seems interesting though... if I understand correctly, it enables the flag if Wayland is being used in the user's configuration?
