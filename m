From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Fri, 31 Jul 2020 18:06:09 +0000
Message-ID: <94345.rc463755604@nixpkgs.nixlore.dev>
In-Reply-To: <94345.patch.ec0f69b0a907@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev> <94345.patch.ec0f69b0a907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#discussion_r463755604
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/chruby-fish/default.nix b/pkgs/development/tools/misc/chruby-fish/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "15q0ywsn9pcypbpvlq0wb41x4igxm9bsvhg9a05dqw1n437qjhyb";
> +  };
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    description = "Thin wrapper around chruby to make it work with the Fish shell";
> +    homepage = "https://github.com/JeanMertz/chruby-fish";

Doesn't that means that you should wrap this with chruby?
