From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-compose: 0.1.8 -> 1.0.3
Date: Wed, 22 Dec 2021 13:33:18 +0000
Message-ID: <151702.rc773890080@nixpkgs.nixlore.dev>
In-Reply-To: <151702.patch.95899e006039@nixpkgs.nixlore.dev>
References: <151702@nixpkgs.nixlore.dev> <151702.patch.95899e006039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151702#discussion_r773890080
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-compose/default.nix b/pkgs/applications/virtualization/podman-compose/default.nix
> @@ -1,18 +1,17 @@
> [...]
>  
> -  # "This project is still under development." -- README.md
>    src = fetchFromGitHub {
>      repo = "podman-compose";
>      owner = "containers";
> -    rev = version;
> -    sha256 = "sha256-BN6rG46ejYY6UCNjKYQpxPQGTW3x12zpGDnH2SKn304=";
> +    rev = "v" + version;

```suggestion
    rev = "v${version}";
```
