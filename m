From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Disable bash tracing
Date: Tue, 07 Dec 2021 13:08:19 +0000
Message-ID: <147498.rc763974779@nixpkgs.nixlore.dev>
In-Reply-To: <147498.patch.e37aab2130e4@nixpkgs.nixlore.dev>
References: <147498@nixpkgs.nixlore.dev> <147498.patch.e37aab2130e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147498#discussion_r763974779
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -616,6 +617,8 @@ in {
>    options = {
>      security.acme = {
>  
> +      enableDebugLogs = mkEnableOption "debug logging in the acme script" // { default = true; };

This works yeah? I'm always adding brackets in an abundance of caution
