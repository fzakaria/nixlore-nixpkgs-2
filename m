From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Thu, 25 Feb 2021 19:06:12 +0000
Message-ID: <106901.rc583092685@nixpkgs.nixlore.dev>
In-Reply-To: <106901.patch.d87a39df1598@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.patch.d87a39df1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r583092685
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -m644 -Dt $out/${pname} plugin.yaml
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Helm plugin that shows a diff";
> +    inherit (src.meta) homepage;
> +    license = licenses.apsl20;
> +    maintainers = with maintainers; [ yurrriq ];

As I've stopped using this one a while back, I'd prefer someone else to be (an additional) maintainer, but I'm happy to be a fallback.
