From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init/nutils
Date: Mon, 25 Apr 2022 13:24:59 +0000
Message-ID: <169716.rc857623033@nixpkgs.nixlore.dev>
In-Reply-To: <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
References: <169716@nixpkgs.nixlore.dev> <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169716#discussion_r857623033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringly/default.nix b/pkgs/development/python-modules/stringly/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    typing-extensions
> +  ];
> +
> +  meta = with lib; {
> +    description = "Stringly: Human Readable Object Serialization";
> +    homepage = "https://github.com/evalf/stringly";
> +    license = licenses.mit;
> +    maintainers = [ lib.maintainers.Scriptkiddi ];

```suggestion
    maintainers = [ maintainers.Scriptkiddi ];
```
