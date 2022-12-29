From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 1.2.1 -> 1.4.1
Date: Thu, 29 Dec 2022 14:37:06 +0000
Message-ID: <207624.rc1058987847@nixpkgs.nixlore.dev>
In-Reply-To: <207624.rc1058985876@nixpkgs.nixlore.dev>
References: <207624@nixpkgs.nixlore.dev> <207624.rc1058985876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207624#discussion_r1058987847
X-GitHub-Login: Madouura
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

Is there a standard for this in nixpkgs?
I personally think a (newline) separation between single and multi-line declarations is more readable.
