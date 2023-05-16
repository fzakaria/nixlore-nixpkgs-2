From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 16 May 2023 12:11:45 +0000
Message-ID: <227333.rc1195069958@nixpkgs.nixlore.dev>
In-Reply-To: <227333.patch.b86f1130de16@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.patch.b86f1130de16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1195069958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "opentelemetry.semconv" ];
> +
> +  meta = with lib; {
> +    homepage =
> +      "https://github.com/open-telemetry/opentelemetry-python/tree/main/opentelemetry-semantic-conventions";

```suggestion
    homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/opentelemetry-semantic-conventions";
```
