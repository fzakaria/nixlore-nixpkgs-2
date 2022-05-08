From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Sun, 08 May 2022 23:04:52 +0000
Message-ID: <153481.rc867552908@nixpkgs.nixlore.dev>
In-Reply-To: <153481.r965489167@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.r965489167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r867552908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bird/bird-lg.nix b/pkgs/servers/bird/bird-lg.nix
> @@ -0,0 +1,49 @@
> [...]
> +      src = fetchFromGitHub {
> +        owner = "xddxdd";
> +        repo = "bird-lg-go";
> +        rev = "348295b9aa954a92df2cf6b1179846a9486dafc0";
> +        sha256 = "sha256-2t8ZP9Uc0sJlqWiJMq3MVoARfMKsuTXJkuOid0oWgyY=";
> +      };
> +
> +      vendorSha256 = vendorSha;

```suggestion
      inherit vendorSha256;
```
