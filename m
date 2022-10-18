From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncua: init at 1.0.0
Date: Tue, 18 Oct 2022 21:06:57 +0000
Message-ID: <196552.rc998713290@nixpkgs.nixlore.dev>
In-Reply-To: <196552.patch.88707c9dc70e@nixpkgs.nixlore.dev>
References: <196552@nixpkgs.nixlore.dev> <196552.patch.88707c9dc70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196552#discussion_r998713290
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncua/default.nix b/pkgs/development/python-modules/asyncua/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  disabledTests = [
> +    "test_cli_tools_which_require_sigint" # Hard coded path only works from root of src
> +  ];
> +
> +  meta = with lib; {
> +    description = "OPC UA / IEC 62541 Client and Server for Python >= 3.7 and pypy3";

Opinionated change.

```suggestion
    description = "OPC UA / IEC 62541 Client and Server for Python";
```
