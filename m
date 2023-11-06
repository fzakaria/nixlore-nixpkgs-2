From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: 2.1.53 -> 2.1.54
Date: Mon, 06 Nov 2023 22:31:22 +0000
Message-ID: <240851.rc1384116849@nixpkgs.nixlore.dev>
In-Reply-To: <240851.patch.722129d33b98@nixpkgs.nixlore.dev>
References: <240851@nixpkgs.nixlore.dev> <240851.patch.722129d33b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240851#discussion_r1384116849
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -271,7 +271,7 @@ in
>                sub_filter '"/BASE_PATH/monacoeditorwork/' '"$http_x_ingress_path/assets/';
>                sub_filter 'return"/BASE_PATH/"' 'return window.baseUrl';
>                sub_filter '<body>' '<body><script>window.baseUrl="$http_x_ingress_path/";</script>';
> -              sub_filter_types text/css application/javascript;
> +              sub_filter_types text/css text/javascript;

Hold on, why was this mime type changed? It doesn't look related to mailcap?
