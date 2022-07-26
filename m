From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.19
Date: Tue, 26 Jul 2022 17:17:11 +0000
Message-ID: <143475.rc930228351@nixpkgs.nixlore.dev>
In-Reply-To: <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
References: <143475@nixpkgs.nixlore.dev> <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143475#discussion_r930228351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/equinix-labs/otel-cli";
> +    description = "a cli tool for otel instrumenting command line work";
> +    platforms = ["x86_64-linux" "i686-linux" "aarch64-linux"];
> +    license = with licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ emattiza ];

```suggestion
    maintainers = with maintainers; [ emattiza ];
```
