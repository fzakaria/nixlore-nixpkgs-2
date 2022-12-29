From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 1.2.1 -> 1.4.1
Date: Thu, 29 Dec 2022 17:14:25 +0000
Message-ID: <207624.rc1059066312@nixpkgs.nixlore.dev>
In-Reply-To: <207624.rc1058985876@nixpkgs.nixlore.dev>
References: <207624@nixpkgs.nixlore.dev> <207624.rc1058985876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207624#discussion_r1059066312
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/svt-av1/default.nix b/pkgs/tools/video/svt-av1/default.nix
> @@ -1,20 +1,35 @@
> [...]
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };
>  
>    meta = with lib; {
> +    homepage = "https://gitlab.com/AOMediaCodec/SVT-AV1";
>      description = "AV1-compliant encoder/decoder library core";
> +

> Is there a standard for this in nixpkgs?

there isn't. there isn't even a recommendation. whatever anyone comments is their personal preference.

there's https://github.com/NixOS/rfcs/pull/101, but that's still not merged.
