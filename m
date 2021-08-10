From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: 20.10.7 -> 20.10.8
Date: Tue, 10 Aug 2021 13:28:50 +0000
Message-ID: <132717.rc686019060@nixpkgs.nixlore.dev>
In-Reply-To: <132717.rc686007711@nixpkgs.nixlore.dev>
References: <132717@nixpkgs.nixlore.dev> <132717.rc686007711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132717#discussion_r686019060
X-GitHub-Login: amaxine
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

That's a good idea, but let's do it in a separate PR?
