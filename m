From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm-mapkubeapis: init at 0.1.0
Date: Tue, 21 Feb 2023 18:52:30 +0000
Message-ID: <217530.rc1113454155@nixpkgs.nixlore.dev>
In-Reply-To: <217530.patch.b73f7b029fcb@nixpkgs.nixlore.dev>
References: <217530@nixpkgs.nixlore.dev> <217530.patch.b73f7b029fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217530#discussion_r1113454155
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -m644 -Dt $out/${pname} plugin.yaml
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Helm plugin to map helm release deprecated Kubernetes APIs in-place";
> +    homepage = "https://github.com/helm/helm-mapkubeapis";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ flokli ];

Please add yourself as maintainer too ;-) You can do this by adding yourself to `maintainers/maintainer-list.nix` (in a previous commit), and then referring to your nick here.
