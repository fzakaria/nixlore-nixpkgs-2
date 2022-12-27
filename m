From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Tue, 27 Dec 2022 23:16:59 +0000
Message-ID: <207453.rc1057970602@nixpkgs.nixlore.dev>
In-Reply-To: <207453.rc1057424851@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.rc1057424851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1057970602
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/ulogd.nix b/nixos/modules/services/logging/ulogd.nix
> @@ -0,0 +1,50 @@
> [...]
> +            file = "/var/log/ulogd.pcap";
> +            sync = 1;
> +          };
> +        };
> +        type = settingsFormat.type;
> +        default = { };
> +        description = lib.mdDoc
> +          "Configuration for ulogd. See {file}`/share/doc/ulogd/` in `pkgs.ulogd.doc`.";

Nothing official really, except [this](https://www.netfilter.org/projects/ulogd/index.html). The documentation shipped with the package is hosted on third-party sites, if that is what you want.
