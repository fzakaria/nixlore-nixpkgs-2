From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Sun, 31 Oct 2021 21:41:45 +0000
Message-ID: <142708.rc739879997@nixpkgs.nixlore.dev>
In-Reply-To: <142708.patch.818b88aa9c4b@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.patch.818b88aa9c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r739879997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pythonImportsCheck = [ "generic" ];
> +
> +  meta = with lib; {
> +    description = "Generic programming (Multiple dispatch) library for Python";
> +    maintainers = with maintainers; [ wolfangaukang ];
> +    homepage = "https://github.com/gaphor/generic";
> +    license = licenses.bsdOriginal;
> +    platforms = platforms.unix;

```suggestion
```
that is the default
