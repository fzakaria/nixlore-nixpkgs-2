From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnm: init at 4.0.9
Date: Tue, 07 Feb 2023 15:58:35 +0000
Message-ID: <215131.rc1098859359@nixpkgs.nixlore.dev>
In-Reply-To: <215131.patch.48b23c04ed03@nixpkgs.nixlore.dev>
References: <215131@nixpkgs.nixlore.dev> <215131.patch.48b23c04ed03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215131#discussion_r1098859359
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rnm/default.nix b/pkgs/tools/filesystems/rnm/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    gmp
> +    jpcre2
> +    pcre2
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://neurobin.org/projects/softwares/unix/rnm/";
> +    description = "Bulk rename utility";

Add changelog, if they are available:
```diff
+    changelog = "https://github.com/neurobin/rnm/blob/${version}/ChangeLog";
```

We're also trying to phase out licenses like gpl3, because they're imprecise.
Example change for GPL3 only license:
```diff
-    license = license.gpl3;
+    license = license.gpl3Only;
```
