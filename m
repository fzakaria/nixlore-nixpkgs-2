From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.freebox-api: 0.0.9 -> 0.0.10
Date: Thu, 01 Apr 2021 07:06:10 +0000
Message-ID: <118182.rc605422613@nixpkgs.nixlore.dev>
In-Reply-To: <118182.rc605290910@nixpkgs.nixlore.dev>
References: <118182@nixpkgs.nixlore.dev> <118182.rc605290910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118182#discussion_r605422613
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -277,7 +277,7 @@
>      "foscam" = ps: with ps; [ ]; # missing inputs: libpyfoscam
>      "foursquare" = ps: with ps; [ aiohttp-cors ];
>      "free_mobile" = ps: with ps; [ ]; # missing inputs: freesms
> -    "freebox" = ps: with ps; [ aiohttp-cors netdisco zeroconf ]; # missing inputs: freebox-api
> +    "freebox" = ps: with ps; [ aiohttp-cors freebox-api netdisco zeroconf ];

Should be possible.
