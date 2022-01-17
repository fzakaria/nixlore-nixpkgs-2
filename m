From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gamble: init at 0.10
Date: Mon, 17 Jan 2022 23:25:30 +0000
Message-ID: <155420.rc786329960@nixpkgs.nixlore.dev>
In-Reply-To: <155420.patch.4555282bc1fa@nixpkgs.nixlore.dev>
References: <155420@nixpkgs.nixlore.dev> <155420.patch.4555282bc1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155420#discussion_r786329960
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gamble/default.nix b/pkgs/development/python-modules/gamble/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1lb5x076blnnz2hj7k92pyq0drbjwsls6pmnabpvyvs4ddhz5w9w";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +

```suggestion
  ];

  pythonImportsCheck = [
    "gamble"
  ];
```
