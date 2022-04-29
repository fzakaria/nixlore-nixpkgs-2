From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Fri, 29 Apr 2022 08:33:25 +0000
Message-ID: <136100.rc861576509@nixpkgs.nixlore.dev>
In-Reply-To: <136100.patch.6b8b02cef77a@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev> <136100.patch.6b8b02cef77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#discussion_r861576509
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
> @@ -0,0 +1,57 @@
> [...]
> +# documentation may be, but in very unusual cases $sphinxRoot directory can be
> +# set explicitly.
> +#
> +# Name of the directory relative to ${doc:-$out}/share/doc is normally also
> +# deduced automatically, but can be overriden with $sphinxOutdir variable.
> +#
> +# Sphinx build system can depend on arbitrary amount of python modules, client
> +# code is responsible that all dependencies.

that all dependencies -> for ensuring that all dependencies are present.

Or something like that?
