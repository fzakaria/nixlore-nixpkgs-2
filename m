From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sat, 29 Aug 2020 22:05:58 +0000
Message-ID: <96638.rc479694610@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479689534@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479689534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479694610
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "7.1.0";
> +  sha256 = "996a9d0f271f6c7edbd2d85b2efb6ff4e58d15222e80f87ca17fdbf224e17056";
> +
> +  disabled = !isPy37;
> +
> +  src = fetchPypi { inherit pname version sha256; };
> +
> +  sourceRoot = ".";

I was thinking that is look cleaner. But have seen now that is is normal to have sha256 hash in fetchPypi. So have now changed to the standard way.
