From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya: 0.7.1 -> 0.7.3
Date: Tue, 02 May 2023 13:45:17 +0000
Message-ID: <229320.rc1182571232@nixpkgs.nixlore.dev>
In-Reply-To: <229320.rc1181748466@nixpkgs.nixlore.dev>
References: <229320@nixpkgs.nixlore.dev> <229320.rc1181748466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229320#discussion_r1182571232
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -10,37 +10,45 @@
>  , libiconv
>  , openssl
>  , notmuch
> +, withRusttlsTls ? true
> +, withRusttlsNativeCerts ? withRusttlsTls
> +, withNativeTls ? false

Package `xh`(another Rust package) also uses `withNativeTls` in parameters.  It looks good for me.
