From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix drmSupport flag
Date: Mon, 28 Mar 2022 16:12:32 +0000
Message-ID: <166078.rc836606574@nixpkgs.nixlore.dev>
In-Reply-To: <166078.rc836592215@nixpkgs.nixlore.dev>
References: <166078@nixpkgs.nixlore.dev> <166078.rc836592215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166078#discussion_r836606574
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -98,10 +98,16 @@
>  , googleAPISupport ? geolocationSupport
>  , webrtcSupport ? !privacySupport
>  
> +# digital rights managemewnt
> +
> +# This flag controls whether Firefox will show the nagbar, that allows
> +# users at runtime the choice to enable Widevine CDM support when a site
> +# requests it

I added these options with neutral wording to `common.nix`, PTAL.
