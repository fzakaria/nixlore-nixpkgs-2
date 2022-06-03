From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Fri, 03 Jun 2022 12:15:57 +0000
Message-ID: <173613.rc888888722@nixpkgs.nixlore.dev>
In-Reply-To: <173613@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r888888722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/butler/default.nix b/pkgs/tools/games/butler/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "14wcirxj5xcv60whvd7k8xcky0h2z8ym7gkhfb58vh3pfjcr5j5x";
> +  };
> +
> +  vendorSha256 = "sha256-EIl0ZFDKbZopUR22hp5a2vRUu0O1h1O953NrtoNa2x8=";
> +
> +  proxyVendor = true;

```suggestion
  proxyVendor = true;
  vendorSha256 = "sha256-EIl0ZFDKbZopUR22hp5a2vRUu0O1h1O953NrtoNa2x8=";
```
