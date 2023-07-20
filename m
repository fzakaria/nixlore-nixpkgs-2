From: "mig4ng" <mig4ng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubevpn: init at 1.1.34
Date: Thu, 20 Jul 2023 09:19:48 +0000
Message-ID: <244421.rc1269188576@nixpkgs.nixlore.dev>
In-Reply-To: <244421.rc1269110417@nixpkgs.nixlore.dev>
References: <244421@nixpkgs.nixlore.dev> <244421.rc1269110417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244421#discussion_r1269188576
X-GitHub-Login: mig4ng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubevpn/default.nix b/pkgs/applications/networking/cluster/kubevpn/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # TODO investigate why some config tests are failing
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Create a VPN and connect to Kubernetes cluster network, access resources, and more";
> +    homepage = "https://github.com/KubeNetworks/kubevpn";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mig4ng ];

Added with `src.rev`, thanks for the suggestion 👍
