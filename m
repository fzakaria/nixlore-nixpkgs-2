From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Fri, 02 Apr 2021 12:06:04 +0000
Message-ID: <118109.rc606207197@nixpkgs.nixlore.dev>
In-Reply-To: <118109.patch.e5920f73965c@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev> <118109.patch.e5920f73965c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#discussion_r606207197
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
> @@ -17,12 +17,12 @@ let
>  
>    auto-pairs-kak = buildKakounePluginFrom2Nix {
>      pname = "auto-pairs-kak";
> -    version = "2020-10-04";
> +    version = "2021-03-28";

Can you hold back the update of `auto-pairs-kak`?
The updated version needs `kakoune-cr`, which is not yet in nixpkgs (#115011).
