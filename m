From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Tue, 26 Jan 2021 21:30:19 +0000
Message-ID: <110595.rc564846274@nixpkgs.nixlore.dev>
In-Reply-To: <110595.rc563155096@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.rc563155096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r564846274
X-GitHub-Login: bachp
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

I think having consisten formating that is important, and if it helps automation even more so.
