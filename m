From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Sun, 17 Oct 2021 07:15:33 +0000
Message-ID: <138641.rc730367688@nixpkgs.nixlore.dev>
In-Reply-To: <138641.rc730191420@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev> <138641.rc730191420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#discussion_r730367688
X-GitHub-Login: poscat0x04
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

done
