From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sacad: init at 2.3.4
Date: Sun, 28 Feb 2021 12:28:08 +0000
Message-ID: <114618.rc584288309@nixpkgs.nixlore.dev>
In-Reply-To: <114618.rc584286446@nixpkgs.nixlore.dev>
References: <114618@nixpkgs.nixlore.dev> <114618.rc584286446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114618#discussion_r584288309
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web-cache/default.nix b/pkgs/development/python-modules/web-cache/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1d8f1s3i0s3h1jqvjq6cp639hhbbpxvyq7cf9dwzrvvvr0s0m8fm";
> +  };
> +
> +  # web_cache doesn't have tests

Whoops, should have made it clearer that the archive `fetchPypi` fetches doesn't come with tests.
