From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spicedb/zed: init at 1.11.0/0.4.4
Date: Fri, 05 Aug 2022 07:29:36 +0000
Message-ID: <184835.rc938527300@nixpkgs.nixlore.dev>
In-Reply-To: <184835.patch.745b452ada2d@nixpkgs.nixlore.dev>
References: <184835@nixpkgs.nixlore.dev> <184835.patch.745b452ada2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184835#discussion_r938527300
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/spicedb/zed.nix b/pkgs/servers/spicedb/zed.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-tw8Z8JtmmRLcvFacRDAdIi6TyMtm9FAZvRYNgd49qXg=";
> +  };
> +
> +  vendorHash = "sha256-/BxQiaBFkJsySnQRU870CzvPxtPwvdwx4DwSzhaYYYQ=";
> +
> +  meta = with lib; {
> +    description = "Command line for managing SpiceDB.";

```suggestion
    description = "Command line for managing SpiceDB";
```
No need to include a period in the end.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
