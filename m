From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Sat, 23 Jan 2021 21:31:46 +0000
Message-ID: <110595.rc563201871@nixpkgs.nixlore.dev>
In-Reply-To: <110595.rc563155096@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.rc563155096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r563201871
X-GitHub-Login: SuperSandro2000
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

Packages after an option usually belong to it. You can use new lines to make that clear. Also mpv is not a good reference here because no one changed that line in 5 years and you introduced that formatting https://github.com/NixOS/nixpkgs/commit/6fabc515d01a5644a027a7d12f845979fce023a3 .

I would like to see that removed to make treewide changes easier where this formatting is not assumed.
