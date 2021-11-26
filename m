From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 12:17:48 +0000
Message-ID: <147036.rc757455927@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.e54be9a1383a@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.e54be9a1383a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757455927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      to terms and other things) into a final spec document, with appropriate boilerplate,
> +      bibliography, indexes, etc all filled in. It's used on specs for CSS
> +      and many other W3C working groups, WHATWG, the C++ standards committee, and elsewhere!
> +    '';
> +    homepage = "https://tabatkins.github.io/bikeshed/";
> +    license = licenses.cc0;
> +    maintainers = [ maintainers.kvark ];
> +    platforms = platforms.unix;

```suggestion
```
buildPythonApplication defaults to this.
