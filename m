From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mount-zip: init at 1.0.8
Date: Thu, 06 Apr 2023 02:57:36 +0000
Message-ID: <222982.rc1159234991@nixpkgs.nixlore.dev>
In-Reply-To: <222982.patch.754fd32de446@nixpkgs.nixlore.dev>
References: <222982@nixpkgs.nixlore.dev> <222982.patch.754fd32de446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222982#discussion_r1159234991
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mount-zip/default.nix b/pkgs/tools/filesystems/mount-zip/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mount-zip";
> +  version = "1.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "mount-zip";
> +    rev = "v1.0.8";

```suggestion
    rev = "v${version}";
```
