From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Wed, 01 Feb 2023 01:04:06 +0000
Message-ID: <213510.rc1092644800@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1090700799@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1090700799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1092644800
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/0001-Support-mixed-addr-configuration-for-PROXY-protocol-.patch b/pkgs/servers/http/nginx/0001-Support-mixed-addr-configuration-for-PROXY-protocol-.patch
> @@ -0,0 +1,58 @@
> [...]
> +From: Raito Bezarius <masterancpp@gmail.com>
> +Date: Mon, 30 Jan 2023 04:06:16 +0100
> +Subject: [PATCH] Support mixed addr configuration for PROXY protocol in HTTP
> + realip module
> +
> +This ensures that under `real_ip_header proxy_protocol`, if a request is
> +received on a `listen` block which do not contain `proxy_protocol`, it
> +is not rejected by NGINX.

(I have a small test with `curl --haproxy-protocol` that I'm trying to make work to spoof some IP and show that my theory is right.)
