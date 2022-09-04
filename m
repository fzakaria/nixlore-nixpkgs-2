From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20210518.0 -> 20220905.0
Date: Sun, 04 Sep 2022 20:20:39 +0000
Message-ID: <189698.rc962364452@nixpkgs.nixlore.dev>
In-Reply-To: <189698.patch.f548decfff50@nixpkgs.nixlore.dev>
References: <189698@nixpkgs.nixlore.dev> <189698.patch.f548decfff50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189698#discussion_r962364452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -1,127 +1,43 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "google";
> -    repo  = "gvisor";
> -    rev   = "release-${version}";
> -    sha256 = "15a6mlclnyfc9mx3bjksnnf4vla0xh0rv9kxdp34la4gw3c4hksn";
> +    repo = "gvisor";
> +    rev = "release-${version}";
> +    sha256 = "sha256-TUQsT6tqQgN459k25T4QSzMWBHSxvkvVyjbyI10j2J0=";

```suggestion
    sha256 = "sha256-YXJ1lnTIeULgv8vlpEhgwGzKlHYFVBG5LzqOdRPLWgU=";
```
