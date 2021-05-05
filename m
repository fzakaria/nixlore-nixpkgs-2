From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Wed, 05 May 2021 23:34:09 +0000
Message-ID: <104712.rc626984030@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc626935282@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc626935282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r626984030
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      pname = "security-wordlists";
> +      version = "unstable-2020-11-23";
> +
> +      name = "${pname}-${version}";
> +
> +      paths = wordlistPackages;
> +
> +      dontUnpack = true;

I don't really know which line this comment applies to...
If it is about `dontUnpack`, it is documented at https://nixos.org/manual/nixpkgs/stable/#ssec-unpack-phase; If it is about `paths`, then it is a parameter of the `symlinkJoin` function used, and it is documented at https://nixos.org/manual/nixpkgs/stable/#chap-trivial-builders .
