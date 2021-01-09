From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nvidia-docker/podman: refactor nvidia container runtime support
Date: Sat, 09 Jan 2021 16:36:44 +0000
Message-ID: <108862.rc554445826@nixpkgs.nixlore.dev>
In-Reply-To: <108862.patch.4cd4468144b1@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev> <108862.patch.4cd4468144b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862#discussion_r554445826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.3.0";
> +  src = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "04284bhgx4j55vg9ifvbji2bvmfjfy3h1lq7q356ffgw3yr9n0hn";
> +  };
> +  vendorSha256 = "17zpiyvf22skfcisflsp6pn56y6a793jcx89kw976fq2x5br1bz7";

```suggestion
  version = "1.3.0";

  src = fetchFromGitHub {
    owner = "NVIDIA";
    repo = pname;
    rev = "v${version}";
    sha256 = "04284bhgx4j55vg9ifvbji2bvmfjfy3h1lq7q356ffgw3yr9n0hn";
  };

  vendorSha256 = "17zpiyvf22skfcisflsp6pn56y6a793jcx89kw976fq2x5br1bz7";
```
