From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Thu, 16 Feb 2023 09:02:28 +0000
Message-ID: <215330.rc1108190786@nixpkgs.nixlore.dev>
In-Reply-To: <215330.rc1108148100@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.rc1108148100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1108190786
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -34,12 +36,17 @@ rustPlatform.buildRustPackage rec {
>        openssl
>      ];
>  
> -  # flag added because without end-to-end testing is ran which requires
> -  # additional tooling and servers to test
> +  # TODO: remove this flag once this issue is fixed:
> +  # https://todo.sr.ht/~soywod/pimalaya/36

I wasn't 100% sure on this one, but cool.
