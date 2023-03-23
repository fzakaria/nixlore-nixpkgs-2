From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}-unwrapped: init at 112.0b6
Date: Thu, 23 Mar 2023 18:11:19 +0000
Message-ID: <222701.rc1146628924@nixpkgs.nixlore.dev>
In-Reply-To: <222701.rc1146595778@nixpkgs.nixlore.dev>
References: <222701@nixpkgs.nixlore.dev> <222701.rc1146595778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222701#discussion_r1146628924
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -5,6 +5,8 @@
>  , binaryName ? "firefox"
>  , application ? "browser"
>  , applicationName ? "Mozilla Firefox"
> +# Optional path of which branding should be used

Removed it.
