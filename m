From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.30.4+k0s.0
Date: Sat, 02 Nov 2024 14:03:53 +0000
Message-ID: <258846.rc1826574697@nixpkgs.nixlore.dev>
In-Reply-To: <258846.patch.a6ec51e4ffa6@nixpkgs.nixlore.dev>
References: <258846@nixpkgs.nixlore.dev> <258846.patch.a6ec51e4ffa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258846#discussion_r1826574697
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k0s/default.nix b/pkgs/applications/networking/cluster/k0s/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "k0s - The Zero Friction Kubernetes";
> +      homepage = "https://k0sproject.io";
> +      license = licenses.asl20;
> +      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +      mainProgram = "k0s";
> +      maintainers = with maintainers; [ twz123 ];

```suggestion
    meta = {
      description = "Zero Friction Kubernetes";
      homepage = "https://k0sproject.io";
      license = lib.licenses.asl20;
      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
      mainProgram = "k0s";
      maintainers = with lib.maintainers; [ twz123 ];
```
