From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beancount_docverif: init at 1.0.0
Date: Tue, 23 Jun 2020 23:12:25 +0000
Message-ID: <91297.rc444557703@nixpkgs.nixlore.dev>
In-Reply-To: <91297.patch.059316678f2b@nixpkgs.nixlore.dev>
References: <91297@nixpkgs.nixlore.dev> <91297.patch.059316678f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91297#discussion_r444557703
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount_docverif/default.nix b/pkgs/development/python-modules/beancount_docverif/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +        - Require that every transaction touching an account have an accompanying document on disk.
> +        - Explictly declare the name of a document accompanying a transaction.
> +        - Explicitly declare that a transaction is expected not to have an accompanying document.
> +        - Look for an "implicit" PDF document matching transaction data.
> +        - Associate (and require) a document with any type of entry, including open entries themselves.
> +        - Guarantee integrity: verify that every document declared does in fact exist on disk.
> +    '';
> +    license = stdenv.lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
