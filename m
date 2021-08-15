From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hostess 0.5.2
Date: Sun, 15 Aug 2021 00:37:58 +0000
Message-ID: <132894.rc689009396@nixpkgs.nixlore.dev>
In-Reply-To: <132894.patch.9a1fc1bc9e99@nixpkgs.nixlore.dev>
References: <132894@nixpkgs.nixlore.dev> <132894.patch.9a1fc1bc9e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132894#discussion_r689009396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hostess/default.nix b/pkgs/development/tools/hostess/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cbednarski";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1izszf60nsa6pyxx3kd8qdrz3h47ylm17r9hzh9wk37f61pmm42j";
> +  };
> +
> +  subPackages = ["."];

```suggestion
  subPackages = [ "." ];
```
