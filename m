From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hclfmt: init at 2.12.0
Date: Sun, 24 Jul 2022 06:04:19 +0000
Message-ID: <182472.rc928201061@nixpkgs.nixlore.dev>
In-Reply-To: <182472.patch.c8f12b3f4db5@nixpkgs.nixlore.dev>
References: <182472@nixpkgs.nixlore.dev> <182472.patch.c8f12b3f4db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182472#discussion_r928201061
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hclfmt/default.nix b/pkgs/development/tools/hclfmt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = {
> +    description = "a code formatter for the Hashicorp Configuration Language (HCL) format";
> +    homepage = "https://github.com/hashicorp/hcl/tree/main/cmd/hclfmt";
> +    license = lib.licenses.mpl20;
> +    maintainers = [
> +      lib.maintainers.zimbatm
> +    ];
> +  };

```suggestion
  meta = with lib; {
    description = "a code formatter for the Hashicorp Configuration Language (HCL) format";
    homepage = "https://github.com/hashicorp/hcl/tree/main/cmd/hclfmt";
    license = licenses.mpl20;
    maintainers = with maintainers; [ zimbatm ];
  };
```
