From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xenon: init at 0.9.1
Date: Wed, 11 Oct 2023 12:14:27 +0000
Message-ID: <260340.rc1354871514@nixpkgs.nixlore.dev>
In-Reply-To: <260340.patch.12a3171606b2@nixpkgs.nixlore.dev>
References: <260340@nixpkgs.nixlore.dev> <260340.patch.12a3171606b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260340#discussion_r1354871514
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenon/package.nix b/pkgs/by-name/xe/xenon/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +python3.pkgs.buildPythonApplication {
> +
> +  inherit pname version;
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-1nRREcPiWLdJpP1CSxuJnZnqGDzqIyNl7i+I/n2AwDs=";

```suggestion
    hash = "sha256-1nRREcPiWLdJpP1CSxuJnZnqGDzqIyNl7i+I/n2AwDs=";
```
