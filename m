From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Tue, 17 May 2022 22:55:14 +0000
Message-ID: <173433.rc875328456@nixpkgs.nixlore.dev>
In-Reply-To: <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r875328456
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/default.nix b/pkgs/applications/emulators/citra/default.nix
> @@ -1,93 +1,45 @@
> [...]
> +  nightly = libsForQt5.callPackage ./generic.nix rec {
> +    pname = "citra-${branch}";
> +    version = "1765";
> +
> +    src = fetchFromGitHub {
> +      owner = "citra-emu";
> +      repo = pname;
> +      rev = "${branch}-${version}";

```suggestion
      rev = "nightly-${version}";
```
