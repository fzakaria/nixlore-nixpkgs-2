From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Wed, 16 Sep 2020 16:53:01 +0000
Message-ID: <97152.rc489583402@nixpkgs.nixlore.dev>
In-Reply-To: <97152.rc483945299@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.rc483945299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r489583402
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,256 @@
> [...]
> +          };
> +          nfs = {
> +            ports = [ 2049 ];
> +          };
> +          tls = {
> +            ports = [ 443 993 995 5223 8443 8883 9243 ];
> +          };
> +        };

The actual deprecation notice is at the end of this: https://www.elastic.co/guide/en/beats/libbeat/master/release-notes-6.0.0-alpha1.html
