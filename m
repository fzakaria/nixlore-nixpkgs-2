From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber: init at 2020-09-23
Date: Fri, 25 Sep 2020 05:39:39 +0000
Message-ID: <98630.rc494758328@nixpkgs.nixlore.dev>
In-Reply-To: <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
References: <98630@nixpkgs.nixlore.dev> <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98630#discussion_r494758328
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/amber/default.nix b/pkgs/tools/graphics/amber/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    owner = "google";
> +    repo = pname;
> +    rev = "0eee2d45d053dfc566baa58442a9b1b708e4f2a7";
> +    sha256 = "1rrbvmn9hvhj7xj89yqvy9mx0vg1qapdm5fkca8mkd3516d9f5pw";
> +  };
> +
> +  buildInputs = [
> +    spirv-headers

Should this be a build input, since below `spirv-headers` is added to the `third-party` directory?
