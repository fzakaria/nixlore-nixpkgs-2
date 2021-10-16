From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Sat, 16 Oct 2021 01:34:58 +0000
Message-ID: <138641.rc730191420@nixpkgs.nixlore.dev>
In-Reply-To: <138641.patch.280e7b93bef6@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev> <138641.patch.280e7b93bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#discussion_r730191420
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -21,6 +25,11 @@
>  , systemd ? null
>    # optionally support DNS-over-HTTPS as a server
>  , withDoH ? false
> +, withECS ? false
> +, withDNSCrypt ? false
> +, withDNSTAP ? false
> +, withTFO ? false
> +, withCacheDB ? false

I think this should be called `withRedis`, other cachedb backends could be added in the future.
