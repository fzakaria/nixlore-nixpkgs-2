From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.17 -> 1.20
Date: Thu, 18 Mar 2021 00:38:00 +0000
Message-ID: <116588.rc596474566@nixpkgs.nixlore.dev>
In-Reply-To: <116588.patch.1156b4d1e9e2@nixpkgs.nixlore.dev>
References: <116588@nixpkgs.nixlore.dev> <116588.patch.1156b4d1e9e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116588#discussion_r596474566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pahole/default.nix b/pkgs/development/tools/misc/pahole/default.nix
> @@ -2,11 +2,12 @@
> [...]
> -  version = "1.17";
> +  version = "1.20";
>    src = fetchgit {
>      url = "https://git.kernel.org/pub/scm/devel/pahole/pahole.git";
>      rev = "v${version}";
> -    sha256 = "13dxsmhpf9n2wqggf4gd6f12rm0vhv0q96jd50gkvaxzzvgpzzbc";
> +    sha256 = "11q9dpfi4qj2v8z0nlf8c0079mlv10ljhh0d1yr0j4ds3saacd15";
> +    fetchSubmodules = true;

Please devendor libbpf.
