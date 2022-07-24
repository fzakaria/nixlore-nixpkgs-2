From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd: unstable-2020-04-16 -> 0.5.18
Date: Sun, 24 Jul 2022 00:12:09 +0000
Message-ID: <182363.rc928177838@nixpkgs.nixlore.dev>
In-Reply-To: <182363.patch.f6c3d27a1310@nixpkgs.nixlore.dev>
References: <182363@nixpkgs.nixlore.dev> <182363.patch.f6c3d27a1310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182363#discussion_r928177838
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/facetimehd/default.nix b/pkgs/os-specific/linux/facetimehd/default.nix
> @@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "patjak";
>      repo = "bcwc_pcie";
> -    rev = "82626d4892eeb9eb704538bf0dc49a00725ff451";
> -    sha256 = "118z6vjvhhcwvs4n3sgwwdagys9w718b8nkh6l9ic93732vv7cqx";
> +    rev = "${version}";

```suggestion
    rev = version;
```
