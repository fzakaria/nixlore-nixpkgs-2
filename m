From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] engage: init at 0.1.2
Date: Tue, 21 Feb 2023 08:03:07 +0000
Message-ID: <217439.rc1112688297@nixpkgs.nixlore.dev>
In-Reply-To: <217439.r1306881909@nixpkgs.nixlore.dev>
References: <217439@nixpkgs.nixlore.dev> <217439.r1306881909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217439#discussion_r1112688297
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/engage/default.nix b/pkgs/development/tools/engage/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-+4uqC0VoBSmkS9hYC1lzWeJmK873slZT04TljHPE+Eo=";
> +
> +  meta = with lib; {
> +    description = "A task runner with DAG-based parallelism";
> +    homepage = "https://or.computer.surgery/charles/engage";
> +    changelog = "https://or.computer.surgery/charles/engage/-/blob/main/CHANGELOG.md";

```diff
-    changelog = "https://or.computer.surgery/charles/engage/-/blob/main/CHANGELOG.md";
+    changelog = "https://or.computer.surgery/charles/engage/-/blob/v${version}/CHANGELOG.md";
```
