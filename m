From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nexus: add jvm package option
Date: Sun, 08 Aug 2021 13:54:14 +0000
Message-ID: <133092.rc684779014@nixpkgs.nixlore.dev>
In-Reply-To: <133092.patch.9cc181f5c624@nixpkgs.nixlore.dev>
References: <133092@nixpkgs.nixlore.dev> <133092.patch.9cc181f5c624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133092#discussion_r684779014
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
> @@ -6,9 +6,7 @@ let
>  
>    cfg = config.services.nexus;
>  
> -in

Please make sure to format with `nixpkgs-fmt`.
