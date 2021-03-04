From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Thu, 04 Mar 2021 12:02:07 +0000
Message-ID: <112318.rc587412752@nixpkgs.nixlore.dev>
In-Reply-To: <112318.patch.5c42f1081bde@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev> <112318.patch.5c42f1081bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#discussion_r587412752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -1,34 +1,67 @@
> [...]
> +    twisted
> +    zope_interface
> +    cffi
> +    cryptography
> +    pynacl
> +  ] ++ (lib.optionals (!isPy3k) [
> +    trollius
> +    futures

```suggestion
```

upstream does no longer list python2 as supported.
