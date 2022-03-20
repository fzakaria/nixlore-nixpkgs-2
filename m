From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unigine-superposition: init at 1.1
Date: Sun, 20 Mar 2022 17:48:42 +0000
Message-ID: <163820.rc830650759@nixpkgs.nixlore.dev>
In-Reply-To: <163820.patch.a9c0d8744dfc@nixpkgs.nixlore.dev>
References: <163820@nixpkgs.nixlore.dev> <163820.patch.a9c0d8744dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163820#discussion_r830650759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +in
> +
> + /*
> +  * We can patch the "/bin/superposition", but "/bin/launcher" checks it for changes.
> +  * For that we need use a buildFHSUserEnv.
> +  * FHS simulates a classic linux shell
> +  */

```suggestion
  # We can patch the "/bin/superposition", but "/bin/launcher" checks it for changes.
  # For that we need use a buildFHSUserEnv.
```
