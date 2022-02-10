From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Thu, 10 Feb 2022 12:29:22 +0000
Message-ID: <155108.rc803623181@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r803623181
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,182 @@
> [...]
> +  version = "7.4.0";
> +
> +  srcs = [
> +    # useing fetchurl or fetchFromGitHub doesn't include the manuals
> +    # due to .gitattributes files
> +    (fetchgit {
> +      url = "https://github.com/Xyce/Xyce.git";
> +      rev = "82f96bbe05bac5921cd6fa1e8bb6a2983a797bf8";

```suggestion
      rev = "Release-${version}";
```
