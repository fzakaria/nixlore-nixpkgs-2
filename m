From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [DRAFT] onlyoffice-documentserver-bin: init at 7.0.1
Date: Thu, 16 Dec 2021 12:27:45 +0000
Message-ID: <138818.rc770494602@nixpkgs.nixlore.dev>
In-Reply-To: <138818.patch.dcc27851ae13@nixpkgs.nixlore.dev>
References: <138818@nixpkgs.nixlore.dev> <138818.patch.dcc27851ae13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138818#discussion_r770494602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    # PAYLOAD_POSITION = '1234                  ' | 0
> +    # [...]
> +    # PRELUDE_POSITION = '1234                  ' | 0
> +    # ^-----20-chars-----^^------22-chars------^
> +    # ^-- grep points here
> +    #
> +    # var_* are as described above
> +    # shift_by seems to be safe so long as all patchelf adjustments occur

```suggestion
    # shift_by seems to be safe so long as all patchelf adjustments occur
```
fixes editor check
