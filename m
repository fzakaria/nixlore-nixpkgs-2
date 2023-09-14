From: "pathway27" <pathway27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bigeye-cli: init at 0.3.42
Date: Thu, 14 Sep 2023 02:27:15 +0000
Message-ID: <255043.rc1325275251@nixpkgs.nixlore.dev>
In-Reply-To: <255043.rc1325215744@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev> <255043.rc1325215744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043#discussion_r1325275251
X-GitHub-Login: pathway27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/bigeye-cli/default.nix b/pkgs/tools/admin/bigeye-cli/default.nix
> @@ -0,0 +1,21 @@
> +{ lib
> +, python3
> +, fetchPypi
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "bigeye_cli";

On [pypi it has underscore](https://pypi.org/project/bigeye-cli/#files), I get an error if I do this:

```
trying https://files.pythonhosted.org/packages/source/b/bigeye-cli/bigeye-cli-0.3.42.tar.gz
...
curl: (22) The requested URL returned error: 404
trying https://pypi.io/packages/source/b/bigeye-cli/bigeye-cli-0.3.42.tar.gz
curl: (22) The requested URL returned error: 404
```
