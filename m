From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datree: init at 0.13.4
Date: Mon, 04 Oct 2021 14:50:41 +0000
Message-ID: <140473.rc721441919@nixpkgs.nixlore.dev>
In-Reply-To: <140473.rc721405311@nixpkgs.nixlore.dev>
References: <140473@nixpkgs.nixlore.dev> <140473.rc721405311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140473#discussion_r721441919
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  ldflags = let t = "sigs.k8s.io/kustomize/api/provenance"; in
> +    [
> +      "-s"
> +      "-X github.com/datreeio/datree/cmd.CliVersion=${version}"
> +    ];
> +
> +  doCheck = false;

No specific reason, I copied it from another package. I enabled them now.
