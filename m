From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Fri, 23 Dec 2022 19:38:08 +0000
Message-ID: <207453.rc1056621900@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1056621900
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ulogd/default.nix b/pkgs/os-specific/linux/ulogd/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Userspace logging daemon for netfilter/iptables";
> +
> +    longDescription = ''
> +      Logging daemon that reads event messages coming from the Netfilter
> +            connection tracking, the Netfilter packet logging subsystem and from the

indentation looks weird
