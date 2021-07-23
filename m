From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gast: patch 0.5.0 to fix NamedExpr parsing
Date: Fri, 23 Jul 2021 13:40:53 +0000
Message-ID: <131237.rc675573591@nixpkgs.nixlore.dev>
In-Reply-To: <131237.patch.2b871bb8d6ef@nixpkgs.nixlore.dev>
References: <131237@nixpkgs.nixlore.dev> <131237.patch.2b871bb8d6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131237#discussion_r675573591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
> @@ -1,16 +1,32 @@
> [...]
> +  # assignment expressions e.g., `x := 1`.
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/serge-sans-paille/gast/commit/3cc9b4d05a80e4bb42882de00df314aaa1e6e591.patch";
> +      sha256 = "0ylpn0x0a4y6139vd048blsh77yd08npjcn4b5ydf89xnji5mlm1";
> +    })
> +  ];
> +  src = fetchFromGitHub {

```suggestion
  ];

  src = fetchFromGitHub {
```
