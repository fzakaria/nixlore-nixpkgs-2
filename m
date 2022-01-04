From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-linter: init at 0.2.5
Date: Tue, 04 Jan 2022 11:27:35 +0000
Message-ID: <149873.rc778009878@nixpkgs.nixlore.dev>
In-Reply-To: <149873.patch.1e674af07ccb@nixpkgs.nixlore.dev>
References: <149873@nixpkgs.nixlore.dev> <149873.patch.1e674af07ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149873#discussion_r778009878
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-linter/default.nix b/pkgs/development/tools/kube-linter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  runVend = false;
> +
> +  meta = with lib; {
> +    description = "A static analysis tool that checks Kubernetes YAML files and Helm charts";
> +    homepage = "https://kubelinter.io";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ kube-linter ];
> +    platforms = platforms.linux ++ platforms.darwin;

This is the default for `buildGoModule`.
```suggestion
```
