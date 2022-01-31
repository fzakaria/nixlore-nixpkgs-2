From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napalm: init at 3.3.1
Date: Mon, 31 Jan 2022 19:58:27 +0000
Message-ID: <156094.rc796017827@nixpkgs.nixlore.dev>
In-Reply-To: <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
References: <156094@nixpkgs.nixlore.dev> <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156094#discussion_r796017827
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ciscoconfparse/default.nix b/pkgs/development/python-modules/ciscoconfparse/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs =
> +    [ passlib dnspython loguru toml ipaddr poetry black Fabric sphinx ];
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with lib; {
> +    description =
> +      "Parse, Audit, Query, Build, and Modify Cisco IOS-style configurations";

For consistency:
```suggestion
    description = "Parse, Audit, Query, Build, and Modify Cisco IOS-style configurations";
```
