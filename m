From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tau-helium: init at 1.5.8
Date: Tue, 12 Sep 2023 18:49:19 +0000
Message-ID: <251902.rc1323433316@nixpkgs.nixlore.dev>
In-Reply-To: <251902.patch.d60b11202916@nixpkgs.nixlore.dev>
References: <251902@nixpkgs.nixlore.dev> <251902.patch.d60b11202916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251902#discussion_r1323433316
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tau-helium/default.nix b/pkgs/data/themes/tau-helium/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "tau-helium";
> +  version = "1.5.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "tau-OS";
> +    repo = "tau-helium";
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-aeCcxg5CJ4gvRQoQm6gBgnSCyixNjCn9pirGJOOQCdI=";

```suggestion
    hash = "sha256-aeCcxg5CJ4gvRQoQm6gBgnSCyixNjCn9pirGJOOQCdI=";
```
