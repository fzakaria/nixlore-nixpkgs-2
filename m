From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Added checks for new addon behaviour since v91
Date: Wed, 11 Aug 2021 18:21:29 +0000
Message-ID: <133504.rc687070354@nixpkgs.nixlore.dev>
In-Reply-To: <133504.patch.d031843a1eee@nixpkgs.nixlore.dev>
References: <133504@nixpkgs.nixlore.dev> <133504.patch.d031843a1eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133504#discussion_r687070354
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24470,6 +24470,7 @@ with pkgs;
>    firefox-esr-wayland = wrapFirefox firefox-esr-91-unwrapped { forceWayland = true; };
>    firefox-esr-78 = wrapFirefox firefox-esr-78-unwrapped { };
>    firefox-esr-91 = wrapFirefox firefox-esr-91-unwrapped { };
> +  firefox-esr-unwrapped = firefoxPackages.firefox-esr-91;

firefox-esr-unwrapped being 91.x while firefox-esr is 78.x seems… interesting
