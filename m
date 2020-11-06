From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-image-utils: init at 2012-08-08
Date: Fri, 06 Nov 2020 18:19:04 +0000
Message-ID: <102959.rc518924581@nixpkgs.nixlore.dev>
In-Reply-To: <102959.patch.51ebd6183e0d@nixpkgs.nixlore.dev>
References: <102959@nixpkgs.nixlore.dev> <102959.patch.51ebd6183e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102959#discussion_r518924581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/android-image-utils/default.nix b/pkgs/development/mobile/android-image-utils/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "1097722a3e5c92e6bef32c1c5eb75f199411c944";
> +    sha256 = "16qwiazik6yqnp2bdrmg603ddz62xk75xqjn5272c4mw5f7kv2q1";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ zlib ];
> +
> +  postPatch = "cd android/image-utils && ls";

```suggestion
  postPatch = "cd android/image-utils";
```

Also I think this is not the correct position to change directories but I am not sure how to do it correctly.
