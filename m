From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.ihatemoney: 4.2 -> 5.1.1
Date: Sun, 24 Oct 2021 14:21:20 +0000
Message-ID: <142743.rc735126023@nixpkgs.nixlore.dev>
In-Reply-To: <142743.patch.076ffa9cf073@nixpkgs.nixlore.dev>
References: <142743@nixpkgs.nixlore.dev> <142743.patch.076ffa9cf073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142743#discussion_r735126023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-talisman/default.nix b/pkgs/development/python-modules/flask-talisman/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "11gjgqkpj2yqydb0pfhjyx56iy4l9szgz33vg5d7bw8vqp02wl2x";
> +  };
> +
> +  propagatedBuildInputs = [
> +    flask

It would be smarter to not propagate flask for every plugin like we go for pytest otherwise overwriting flask is a nightmare.
