From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pytest-postgresql: init at 4.1.1
Date: Mon, 07 Aug 2023 19:45:58 +0000
Message-ID: <206074.rc1286323916@nixpkgs.nixlore.dev>
In-Reply-To: <206074.patch.8f211dba42a9@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev> <206074.patch.8f211dba42a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074#discussion_r1286323916
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [psutil];
> +
> +  checkInputs = [pytestCheckHook pytest-cov python-daemon netcat procps];
> +
> +  pythonImportsCheck = ["mirakuru"];
> +
> +  meta = with lib; {
> +    description = "Process executor (not only) for tests";

```suggestion
    description = "Process executor for tests and more";
```
