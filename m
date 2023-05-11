From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmocc: update license
Date: Thu, 11 May 2023 16:50:21 +0000
Message-ID: <231315.rc1191453795@nixpkgs.nixlore.dev>
In-Reply-To: <231315.patch.74598a1e5f9b@nixpkgs.nixlore.dev>
References: <231315@nixpkgs.nixlore.dev> <231315.patch.74598a1e5f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231315#discussion_r1191453795
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cosmocc/default.nix b/pkgs/development/tools/cosmocc/default.nix
> @@ -10,7 +10,7 @@ let
>          meta = with lib; {
>            homepage = "https://justine.lol/cosmopolitan/";
>            description = "compilers for Cosmopolitan C/C++ programs";
> -          license = licenses.mit;
> +          license = licenses.isc;

```suggestion
          inherit (cosmopolitan.meta) license;
```

Also, I suggest 
- inherit everything from cosmopolitan.meta except description
- remove meta.homepage.
