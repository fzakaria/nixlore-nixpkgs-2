From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Fri, 25 Nov 2022 09:15:11 +0000
Message-ID: <202692.rc1032155651@nixpkgs.nixlore.dev>
In-Reply-To: <202692.rc1031683762@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev> <202692.rc1031683762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#discussion_r1032155651
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    wrapGAppsHook4
> +  ] ++ (with rustPlatform; [
> +    cargoSetupHook
> +    rust.cargo
> +    rust.rustc
> +  ]);
> +
> +  buildInputs = [

`ERROR loupe::widgets::image_page > Could not load image: Unrecognised image file format`

I guess I could try the `eog` bits and see if it fixes things
