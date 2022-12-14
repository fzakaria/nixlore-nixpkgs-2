From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.20
Date: Wed, 14 Dec 2022 20:56:25 +0000
Message-ID: <203582.rc1048964091@nixpkgs.nixlore.dev>
In-Reply-To: <203582.patch.56a9ace93351@nixpkgs.nixlore.dev>
References: <203582@nixpkgs.nixlore.dev> <203582.patch.56a9ace93351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203582#discussion_r1048964091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      'const minimumPath = `/bin:/usr/bin`' \
> +      'const minimumPath = `'"$PATH"'`'
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/equinix-labs/otel-cli";
> +    description = "A command-line tool for sending OpenTelemetry traces";
> +    changelog = "https://github.com/equinix-labs/${pname}/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/equinix-labs/otel-cli/releases/tag/v${version}";
```
