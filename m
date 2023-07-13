From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nexus: add jvm package option
Date: Thu, 13 Jul 2023 21:15:40 +0000
Message-ID: <133092.rc1263061267@nixpkgs.nixlore.dev>
In-Reply-To: <133092.rc684779014@nixpkgs.nixlore.dev>
References: <133092@nixpkgs.nixlore.dev> <133092.rc684779014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133092#discussion_r1263061267
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
> @@ -6,9 +6,7 @@ let
>  
>    cfg = config.services.nexus;
>  
> -in

There is currently no official formater for nixpkgs despite the name of nixpkgs-fmt. There is a formatting rfc in progress and the reference implementation can be found here:  https://github.com/serokell/nixfmt/pull/118
