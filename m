From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Wed, 27 Jan 2021 08:45:12 +0000
Message-ID: <110595.rc565123238@nixpkgs.nixlore.dev>
In-Reply-To: <110595.rc563155096@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.rc563155096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r565123238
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

Done, more opaque and bots and `sed` love it. Now if we could stop focusing on stylistic changes...
