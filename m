From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfk8s: init at 0.1.0
Date: Tue, 09 Mar 2021 15:41:33 +0000
Message-ID: <115544.rc590482650@nixpkgs.nixlore.dev>
In-Reply-To: <115544.patch.c870a98ba32c@nixpkgs.nixlore.dev>
References: <115544@nixpkgs.nixlore.dev> <115544.patch.c870a98ba32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115544#discussion_r590482650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tfk8s/default.nix b/pkgs/tools/misc/tfk8s/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +  installPhase = ''
> +    install -D tfk8s -t $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "An utility to convert Kubernetes YAML manifests to Terraform's HCL format.";

```suggestion
    description = "An utility to convert Kubernetes YAML manifests to Terraform's HCL format.";
```
