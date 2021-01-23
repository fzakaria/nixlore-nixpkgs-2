From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Sat, 23 Jan 2021 14:40:12 +0000
Message-ID: <110595.rc563160221@nixpkgs.nixlore.dev>
In-Reply-To: <110595.rc563155096@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.rc563155096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r563160221
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -23,8 +23,22 @@
>  , olm
>  , pkg-config
>  , nlohmann_json
> +, voipSupport ? true
> +  , gst_all_1
> +  , libnice

This is on purpose: it's to distinguish the optional packages, see this expression also [mpv-unwrapped](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/mpv/default.nix#L7).
