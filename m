From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Wed, 09 Dec 2026 19:16:43 +0000
Message-ID: <584100.rc4862216306@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.b127e4a90863@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.b127e4a90863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4862216306
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209191643.CbU96tadEhWc-_Zcr49N86Uqey9tsxLV0J9UMDpOSUE@z>

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -21,14 +21,14 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "devpi-ldap";
> -  version = "2.1.1-unstable-2026-01-22";
> +  version = "2.1.1-unstable-2026-05-08";

```suggestion
  version = "2.2.0";
```

They don't have releases but they do have tags. `Unstable` is highly discouraged.
