From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enkei: init at 0.9.3
Date: Wed, 04 Dec 2024 11:18:20 +0000
Message-ID: <233095.rc1869269990@nixpkgs.nixlore.dev>
In-Reply-To: <233095.patch.9ac332b39f66@nixpkgs.nixlore.dev>
References: <233095@nixpkgs.nixlore.dev> <233095.patch.9ac332b39f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233095#discussion_r1869269990
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enkei/package.nix b/pkgs/by-name/en/enkei/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "enkei";
> +  version = "0.9.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "jwuensche";
> +    repo = pname;

```suggestion
    repo = "enkei";
```
#277994
