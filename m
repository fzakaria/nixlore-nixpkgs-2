From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojq: init at 0.12.7
Date: Tue, 01 Mar 2022 04:06:21 +0000
Message-ID: <162301.rc816433570@nixpkgs.nixlore.dev>
In-Reply-To: <162301.patch.94adf26120fe@nixpkgs.nixlore.dev>
References: <162301@nixpkgs.nixlore.dev> <162301.patch.94adf26120fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162301#discussion_r816433570
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gojq/default.nix b/pkgs/development/tools/gojq/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with lib; {
> +    description = "Pure Go implementation of jq";
> +    homepage = "https://github.com/itchyny/gojq";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aaronjheng ];
> +  };
> +};
> +in self

```suggestion
```
