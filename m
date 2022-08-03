From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove myself as maintainer from some pkgs
Date: Wed, 03 Aug 2022 12:24:04 +0000
Message-ID: <185009.rc936598163@nixpkgs.nixlore.dev>
In-Reply-To: <185009.patch.157a6c26137f@nixpkgs.nixlore.dev>
References: <185009@nixpkgs.nixlore.dev> <185009.patch.157a6c26137f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185009#discussion_r936598163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -121,6 +121,6 @@ buildPythonPackage rec {
>      description = "Man-in-the-middle proxy";
>      homepage = "https://mitmproxy.org/";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ fpletz kamilchm ];
> +    maintainers = with maintainers; [ kamilchm ];

```suggestion
    maintainers = with maintainers; [ kamilchm SuperSandro2000 ];
```

I use this
