From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libroadrunner: init at 2.2.0
Date: Fri, 22 Apr 2022 09:09:53 +0000
Message-ID: <167701.rc855958951@nixpkgs.nixlore.dev>
In-Reply-To: <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
References: <167701@nixpkgs.nixlore.dev> <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167701#discussion_r855958951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroadrunner/default.nix b/pkgs/development/libraries/libroadrunner/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    inherit version;
> +    pname = "roadrunner";
> +
> +    src = fetchFromGitHub {
> +      owner = "sys-bio";
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "sha256:0y7r0f1fm6xw57yf9wximw7vll1bpr7fsx477kraabskvqyfpg7r";

```suggestion
      sha256 = "0y7r0f1fm6xw57yf9wximw7vll1bpr7fsx477kraabskvqyfpg7r";
```
