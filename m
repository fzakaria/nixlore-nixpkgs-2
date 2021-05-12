From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Wed, 12 May 2021 11:04:27 +0000
Message-ID: <122607.rc630941454@nixpkgs.nixlore.dev>
In-Reply-To: <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev> <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#discussion_r630941454
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  disabled = ! pythonAtLeast "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "03a079fe273f42336acdb5953ff5ce7578f93ca6a832b16c835fe337a1e2bd4a";
> +  };
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
