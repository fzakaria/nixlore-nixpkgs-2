From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-kms-plugin: init at 0.7.0
Date: Tue, 07 Mar 2023 02:17:20 +0000
Message-ID: <219900.rc1127270505@nixpkgs.nixlore.dev>
In-Reply-To: <219900.patch.a259a28151bc@nixpkgs.nixlore.dev>
References: <219900@nixpkgs.nixlore.dev> <219900.patch.a259a28151bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219900#discussion_r1127270505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-kms-plugin/default.nix b/pkgs/tools/security/step-kms-plugin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      "step plugin to manage keys and certificates on cloud KMSs and HSMs";
> +    longDescription = ''
> +      An extra script (${getScriptName}) is included to return the path to 'libsofthsm2.so'.
> +    '';
> +    homepage = "https://smallstep.com/cli/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ qbit ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
default for buildGoModule
