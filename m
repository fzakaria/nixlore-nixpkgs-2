From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python37Packages.google-*: Update, others
Date: Wed, 03 Feb 2021 05:45:29 +0000
Message-ID: <111686.rc569146230@nixpkgs.nixlore.dev>
In-Reply-To: <111686.patch.2ecc4cd19fd4@nixpkgs.nixlore.dev>
References: <111686@nixpkgs.nixlore.dev> <111686.patch.2ecc4cd19fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111686#discussion_r569146230
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-bigquery/default.nix b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
> @@ -36,6 +37,7 @@ buildPythonPackage rec {
>      ipython
>      mock
>      pandas
> +    psutil

```suggestion
    psutil
    google-cloud-storage
```
```
builder for '/nix/store/q5dlb6bcnpwbdklfp440rnn0w04jibdk-python3.8-google-cloud-bigquery-2.7.0.drv' failed with exit code 2; last 10 log lines:
  Traceback:
  /nix/store/wkw6fsjasr7jbbrlakxxpbiapa8hws42-python3-3.8.7/lib/python3.8/importlib/__init__.py:127: in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
  tests/system/test_client.py:72: in <module>
      from google.cloud import storage
  E   ImportError: cannot import name 'storage' from 'google.cloud' (unknown location)
```
