From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:25:47 +0000
Message-ID: <144253.rc745789875@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.dbd7ba5f5f08@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.dbd7ba5f5f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745789875
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fields/default.nix b/pkgs/development/python-modules/fields/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  pythonImportsCheck = [ "fields" ];
> +
> +  meta = with lib; {
> +    description = "Container class boilerplate killer";
> +    homepage = "https://github.com/ionelmc/python-fields";
> +    license = licenses.bsd2;
> +    platforms = platforms.linux;

Why is this restricted to Linux? Darwin not allowed?
