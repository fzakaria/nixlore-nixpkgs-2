From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Sat, 06 May 2023 18:53:15 +0000
Message-ID: <215001.rc1186733729@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.601006e6ba3f@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.601006e6ba3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1186733729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = version;
> +    hash = "sha256-eWCOuGtdjBGThAyu15aerclkSWC593VGDPHJ98l30iY=";
> +  };
> +
> +  propagatedBuildInputs = [ distro attrs jsonschema six zipfile2 ];
> +
> +  postPatch = ''
> +    substituteInPlace /build/source/okonomiyaki/runtimes/tests/test_runtime.py \

```
substitute(): ERROR: file '/build/source/okonomiyaki/runtimes/tests/test_runtime.py' does not exist
```
