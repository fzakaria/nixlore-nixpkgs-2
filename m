From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Fri, 17 Feb 2023 15:02:19 +0000
Message-ID: <184586.rc1109936157@nixpkgs.nixlore.dev>
In-Reply-To: <184586@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1109936157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/sftpgo/default.nix b/pkgs/servers/web-apps/sftpgo/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cp -r ./{openapi,static,templates} $out/
> +  '';
> +
> +  meta = with lib; {
> +    description = ''
> +      A Fully featured and highly configurable SFTP server with optional HTTP/S,
> +      FTP/S and WebDAV support
> +    '';

```suggestion
    description = "Fully featured and highly configurable SFTP server with optional HTTP/S, FTP/S and WebDAV support";
```
