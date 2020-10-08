From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{irctokens,ircstates,ircrobots}: init
Date: Thu, 08 Oct 2020 00:09:46 +0000
Message-ID: <99521.rc501378702@nixpkgs.nixlore.dev>
In-Reply-To: <99521.rc500667522@nixpkgs.nixlore.dev>
References: <99521@nixpkgs.nixlore.dev> <99521.rc500667522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99521#discussion_r501378702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rev = version;
> +    sha256 = "06nazfrm2sclp3lpgsn9wl8vmqxvx36s3gr2gnqz3zhjpf3glkxv";
> +  };
> +
> +  propagatedBuildInputs = [
> +    idna
> +    sniffio
> +  ] ++ lib.optional (pythonOlder "3.8") [

Oh, fixed btw.
