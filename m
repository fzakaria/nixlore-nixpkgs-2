From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kestrel: init at 0.9.0
Date: Fri, 24 Jun 2022 17:39:52 +0000
Message-ID: <178872.rc906270970@nixpkgs.nixlore.dev>
In-Reply-To: <178872.patch.00af42ce23c2@nixpkgs.nixlore.dev>
References: <178872@nixpkgs.nixlore.dev> <178872.patch.00af42ce23c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178872#discussion_r906270970
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kestrel/default.nix b/pkgs/tools/security/kestrel/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "kestrel";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "finfet";
> +    repo = "kestrel";
> +    rev = "v0.9.0";

```suggestion
    rev = "v${version}";
```
