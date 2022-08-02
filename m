From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Tue, 02 Aug 2022 14:23:07 +0000
Message-ID: <184586.rc935661556@nixpkgs.nixlore.dev>
In-Reply-To: <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r935661556
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,368 @@
> [...]
> +              freeformType = settingsFormat.type;
> +              options = {
> +                address = mkOption {
> +                  type = types.str;
> +                  default = "127.0.0.1";
> +                  description = mdDoc ''
> +                    Network listen address. Leave blank to listen on all available network interfaces.
> +                    On *NIX you can specify an absolute path to listen on a Unix-domain socket

```suggestion
                    On *NIX you can specify an absolute path to listen on a Unix-domain socket.
```
the other address options seem to be missing their `.` too
