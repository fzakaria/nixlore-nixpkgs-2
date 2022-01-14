From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 16:40:31 +0000
Message-ID: <153072.rc784992746@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r784992746
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,258 @@
> [...]
> +    fi
> +
> +    ${pkgs.coreutils}/bin/ln -sf /etc/NX/server.cfg /var/lib/nxserver/etc
> +    ${pkgs.coreutils}/bin/ln -sf /etc/NX/node.cfg   /var/lib/nxserver/etc
> +    ${pkgs.coreutils}/bin/ln -sf /etc/NX/client.cfg /var/lib/nxserver/etc
> +    ${pkgs.coreutils}/bin/ln -sf /etc/NX/nxserver   /var/lib/nxserver/etc
> +    ${pkgs.coreutils}/bin/ln -sf /etc/NX/nxnode     /var/lib/nxserver/etc
> +    ${pkgs.coreutils}/bin/ln -sf /etc/NX/server     /var/lib/nxserver/etc

```suggestion
    ln -sf /etc/NX/server.cfg /var/lib/nxserver/etc
    ln -sf /etc/NX/node.cfg   /var/lib/nxserver/etc
    ln -sf /etc/NX/client.cfg /var/lib/nxserver/etc
    ln -sf /etc/NX/nxserver   /var/lib/nxserver/etc
    ln -sf /etc/NX/nxnode     /var/lib/nxserver/etc
    ln -sf /etc/NX/server     /var/lib/nxserver/etc
```
