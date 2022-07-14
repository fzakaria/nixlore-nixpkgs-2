From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iredis: init at 1.12.0
Date: Thu, 14 Jul 2022 07:19:09 +0000
Message-ID: <181437.rc920833873@nixpkgs.nixlore.dev>
In-Reply-To: <181437.patch.247ffc0eba22@nixpkgs.nixlore.dev>
References: <181437@nixpkgs.nixlore.dev> <181437.patch.247ffc0eba22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181437#discussion_r920833873
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/iredis/default.nix b/pkgs/tools/admin/iredis/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pygments
> +    click
> +    configobj
> +    importlib-resources
> +    mistune_2_0
> +    packaging
> +    pendulum
> +    prompt_toolkit

```
error: undefined variable 'prompt_toolkit'
```
when trying nixpkgs-review
