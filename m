From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.luv: init at 0.5.7
Date: Tue, 16 Mar 2021 08:30:11 +0000
Message-ID: <116490.rc594953434@nixpkgs.nixlore.dev>
In-Reply-To: <116490.patch.176ab26ccef8@nixpkgs.nixlore.dev>
References: <116490@nixpkgs.nixlore.dev> <116490.patch.176ab26ccef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116490#discussion_r594953434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  checkInputs = [ alcotest ];
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/aantron/luv";
> +    description = "Binding to libuv: cross-platform asynchronous I/O";
> +    license = licenses.lgpl21;
> +    maintainers = [ maintainers.locallycompact maintainers.sternenseemann ];

```suggestion
    maintainers = with maintainers; [ locallycompact sternenseemann ];
```
