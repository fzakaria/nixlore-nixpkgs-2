From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Wed, 09 Aug 2023 02:53:33 +0000
Message-ID: <245670.rc1287874737@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1287848004@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1287848004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1287874737
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  preCheck = ''
> +    # Allow the tests to run `nbqa` itself from the path
> +    export PATH="$out/bin":"$PATH"
> +  '';
> +
> +  nativeCheckInputs = [

I don't understand why it's OK to add so much complexity to save a few characters, but I've done as requested.
