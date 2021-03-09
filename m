From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfk8s: init at 0.1.0
Date: Tue, 09 Mar 2021 15:42:01 +0000
Message-ID: <115544.rc590483058@nixpkgs.nixlore.dev>
In-Reply-To: <115544.patch.c870a98ba32c@nixpkgs.nixlore.dev>
References: <115544@nixpkgs.nixlore.dev> <115544.patch.c870a98ba32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115544#discussion_r590483058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tfk8s/default.nix b/pkgs/tools/misc/tfk8s/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      If you want to copy examples from the Kubernetes documentation or migrate existing YAML manifests and use them with Terraform without having to convert YAML to HCL by hand, this tool is for you.
> +      Features:
> +      * Convert a YAML file containing multiple manifests.
> +      * Strip out server side fields when piping kubectl get $R -o yaml | tfk8s --strip
> +    '';
> +    homepage = "https://github.com/jrhouston/tfk8s/";
> +    maintainers = with maintainers; [ superherointj ];
> +    platforms = with platforms; [ "x86_64-linux" "aarch64-linux" ];

```suggestion
```

This should work on every platform go supports, right?
