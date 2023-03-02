From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-md-report: init at 0.3.0
Date: Thu, 02 Mar 2023 08:18:51 +0000
Message-ID: <218706.rc1122735376@nixpkgs.nixlore.dev>
In-Reply-To: <218706.patch.ec71e78501a3@nixpkgs.nixlore.dev>
References: <218706@nixpkgs.nixlore.dev> <218706.patch.ec71e78501a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218706#discussion_r1122735376
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-md-report/default.nix b/pkgs/development/python-modules/pytest-md-report/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "pytest_md_report" ];
> +
> +  meta = with lib; {
> +    description = "A pytest plugin to make a test results report with Markdown table format";
> +    homepage = "https://github.com/thombashi/pytest-md-report";

```suggestion
    homepage = "https://github.com/thombashi/pytest-md-report";
    changelog = "https://github.com/thombashi/pytest-md-report/releases/tag/v0.3.0";
```
