From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spicedb/zed: init at 1.11.0/0.4.4
Date: Fri, 05 Aug 2022 07:29:28 +0000
Message-ID: <184835.rc938527110@nixpkgs.nixlore.dev>
In-Reply-To: <184835.patch.58ca06ca1b03@nixpkgs.nixlore.dev>
References: <184835@nixpkgs.nixlore.dev> <184835.patch.58ca06ca1b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184835#discussion_r938527110
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/spicedb/default.nix b/pkgs/servers/spicedb/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-lO4H2DlMfYuV2BYPnMV3Ynx0khFE6KDxf/aXA53pBpU";
> +
> +  subPackages = [ "cmd/spicedb" ];
> +
> +  meta = with lib; {
> +    description = "Open source permission database.";

```suggestion
    description = "Open source permission database";
```
