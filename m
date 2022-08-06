From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Sat, 06 Aug 2022 21:57:58 +0000
Message-ID: <171878.rc939579343@nixpkgs.nixlore.dev>
In-Reply-To: <171878.patch.45ed435306d8@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev> <171878.patch.45ed435306d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#discussion_r939579343
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafobj/default.nix b/pkgs/development/python-modules/seafobj/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, boto3
> +, coverage
> +, future
> +, mock
> +, nose
> +, python
> +}:
> +buildPythonPackage {

```suggestion
buildPythonPackage rec {
```
