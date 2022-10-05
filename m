From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libajantv2: init at 16.2-bugfix5
Date: Wed, 05 Oct 2022 20:22:27 +0000
Message-ID: <194572.rc988320680@nixpkgs.nixlore.dev>
In-Reply-To: <194572.patch.a200133ecff8@nixpkgs.nixlore.dev>
References: <194572@nixpkgs.nixlore.dev> <194572.patch.a200133ecff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194572#discussion_r988320680
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libajantv2/default.nix b/pkgs/development/libraries/libajantv2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "ntv2";
> +    rev = "v16.2-bugfix5";
> +    sha256 = "sha256-h5PKWMwqTeI5/EaTWkjYojuvDU0FyMpzIjWB98UOJwc=";
> +  };
> +
> +  configureFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-GNinja"

I'm pretty sure this is the default if `ninja` is present during the build.
```suggestion
```
