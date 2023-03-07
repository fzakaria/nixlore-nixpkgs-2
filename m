From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-kms-plugin: init at 0.7.0
Date: Tue, 07 Mar 2023 02:17:28 +0000
Message-ID: <219900.rc1127270559@nixpkgs.nixlore.dev>
In-Reply-To: <219900.patch.a259a28151bc@nixpkgs.nixlore.dev>
References: <219900@nixpkgs.nixlore.dev> <219900.patch.a259a28151bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219900#discussion_r1127270559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-kms-plugin/default.nix b/pkgs/tools/security/step-kms-plugin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postBuild = ''
> +    mkdir -p $out/bin
> +    ln -s ${getSoftHSMsoPath}/bin/get_softhsm_so_path $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "step plugin to manage keys and certificates on cloud KMSs and HSMs";

```suggestion
    description = "step plugin to manage keys and certificates on cloud KMSs and HSMs";
```
