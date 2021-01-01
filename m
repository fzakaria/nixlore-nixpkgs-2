From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: fix remote_{read,write} options
Date: Fri, 01 Jan 2021 14:52:00 +0000
Message-ID: <108067.rc550775424@nixpkgs.nixlore.dev>
In-Reply-To: <108067.rc550771135@nixpkgs.nixlore.dev>
References: <108067@nixpkgs.nixlore.dev> <108067.rc550771135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108067#discussion_r550775424
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -212,6 +207,32 @@ let
>          Configures the remote write request's TLS settings.
>        '';
>        proxy_url = mkOpt types.str "Optional Proxy URL.";
> +      queue_config = {

No, now I'm trying to be consistent with the official documentation.
