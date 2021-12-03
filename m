From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.80.0 -> 2.12.0
Date: Fri, 03 Dec 2021 07:54:10 +0000
Message-ID: <147131.rc761713540@nixpkgs.nixlore.dev>
In-Reply-To: <147131.rc757451421@nixpkgs.nixlore.dev>
References: <147131@nixpkgs.nixlore.dev> <147131.rc757451421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147131#discussion_r761713540
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix b/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
> @@ -2,23 +2,15 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "1jkwii45hynil1jail9gmz4bak066rdi8zfcczicjsa6npbz50w4";
> +    sha256 = "sha256-Y7NLCooMP78EesG9zivyuaHwl9qHY2GSOTKuHzYWj6c=";
>    };
>  
> -  patches = [
> -    # https://github.com/matteocorti/check_ssl_cert/pull/114
> -    (fetchpatch {

Thanks, done.
