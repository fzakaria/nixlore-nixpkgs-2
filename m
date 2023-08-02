From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 13:56:54 +0000
Message-ID: <245509.rc1281946870@nixpkgs.nixlore.dev>
In-Reply-To: <245509.r1559058904@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.r1559058904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1281946870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python2-derivation.nix b/pkgs/development/interpreters/python/mk-python2-derivation.nix
> @@ -0,0 +1,252 @@
> +# Generic builder.

```suggestion
# Generic builder only used for EOL and deprecated python2
```
lets make it clear that people should not continue to work on this
