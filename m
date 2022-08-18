From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempo: 1.4.1 -> 1.5.0
Date: Thu, 18 Aug 2022 05:38:34 +0000
Message-ID: <187223.rc948667954@nixpkgs.nixlore.dev>
In-Reply-To: <187223.rc948665747@nixpkgs.nixlore.dev>
References: <187223@nixpkgs.nixlore.dev> <187223.rc948665747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187223#discussion_r948667954
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tracing/tempo/default.nix b/pkgs/servers/tracing/tempo/default.nix
> @@ -2,23 +2,22 @@
> [...]
>    vendorSha256 = null;
>  
>    subPackages = [
>      "cmd/tempo-cli"
>      "cmd/tempo-query"
> -    # FIXME: build is broken upstream, enable for next release
> -    # "cmd/tempo-serverless"
> +    "cmd/tempo-serverless"

No, it's example code, but it's worth building to make sure it's correct.
