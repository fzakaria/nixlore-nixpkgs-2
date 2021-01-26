From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Tue, 26 Jan 2021 18:43:38 +0000
Message-ID: <110595.rc564746141@nixpkgs.nixlore.dev>
In-Reply-To: <110595.rc563155096@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.rc563155096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r564746141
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

>  Also mpv is not a good reference here because no one changed that line in 5 years and you introduced that formatting 6fabc51 .

Indeed, I mentioned mpv because I contributed, but it's not a pattern I came up with.

> I would like to see that removed to make treewide changes easier where this formatting is not assumed.

Changing the formatting just so that a regex can perform changes does not seem like a sensible idea.
It should be the other way around, to me.
