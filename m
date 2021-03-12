From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: add optional libva and vulkan support
Date: Fri, 12 Mar 2021 00:09:26 +0000
Message-ID: <116007.rc592819117@nixpkgs.nixlore.dev>
In-Reply-To: <116007.rc592816456@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev> <116007.rc592816456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007#discussion_r592819117
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
> @@ -39,6 +39,9 @@
>  
>  , gsettings-desktop-schemas
>  , gnome3
> +
> +# For video acceleration under libva
> +, libvaSupport ? true, libva ? null

Ok will update. I was following the pattern that I've seen above and elsewhere.
