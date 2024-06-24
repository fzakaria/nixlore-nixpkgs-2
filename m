From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-collector-builder: init at 0.101.0
Date: Mon, 24 Jun 2024 12:07:51 +0000
Message-ID: <258467.rc1650921472@nixpkgs.nixlore.dev>
In-Reply-To: <258467.patch.811caff39f38@nixpkgs.nixlore.dev>
References: <258467@nixpkgs.nixlore.dev> <258467.patch.811caff39f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258467#discussion_r1650921472
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix b/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "OpenTelemetry Collector";
> +    homepage = "https://github.com/open-telemetry/opentelemetry-collector.git";
> +    changelog = "https://github.com/open-telemetry/opentelemetry-collector/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ DavSanchez ];

```suggestion
    maintainers = with lib.maintainers; [ davsanchez ];
```

Note the ofborg eval failure
