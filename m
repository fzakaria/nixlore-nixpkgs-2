From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: init at 0.26.0
Date: Sun, 16 May 2021 11:45:55 +0000
Message-ID: <123232.rc633081507@nixpkgs.nixlore.dev>
In-Reply-To: <123232.patch.7bb30a2bc4e6@nixpkgs.nixlore.dev>
References: <123232@nixpkgs.nixlore.dev> <123232.patch.7bb30a2bc4e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123232#discussion_r633081507
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/default.nix b/pkgs/tools/misc/opentelemetry-collector/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorSha256 = "0anw3l6pq8yys2g2607ndhklb9m1i9krgjrw4wb99igavjzp3wpj";
> +
> +  subPackages = [ "cmd/otelcontribcol" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/open-telemetry/opentelemetry-collector";
> +    description = " OpenTelemetry Collector";

```suggestion
    description = "OpenTelemetry Collector";
```
