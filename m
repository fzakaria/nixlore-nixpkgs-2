From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: 20.10.7 -> 20.10.8
Date: Tue, 10 Aug 2021 13:17:30 +0000
Message-ID: <132717.rc686007711@nixpkgs.nixlore.dev>
In-Reply-To: <132717.patch.078285c64535@nixpkgs.nixlore.dev>
References: <132717@nixpkgs.nixlore.dev> <132717.patch.078285c64535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132717#discussion_r686007711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/1.4.nix b/pkgs/applications/virtualization/containerd/1.4.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  passthru.tests = { inherit (nixosTests) docker; };
> +
> +  meta = with lib; {
> +    homepage = "https://containerd.io/";
> +    description = "A daemon to control runC";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

We should have a docker maintainer group we can just throw into here.
