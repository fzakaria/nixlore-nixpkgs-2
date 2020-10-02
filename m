From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandboxfs: init at 0.2.0
Date: Fri, 02 Oct 2020 16:43:16 +0000
Message-ID: <99353.rc498932627@nixpkgs.nixlore.dev>
In-Reply-To: <99353.rc498632032@nixpkgs.nixlore.dev>
References: <99353@nixpkgs.nixlore.dev> <99353.rc498632032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99353#discussion_r498932627
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sandboxfs/default.nix b/pkgs/tools/filesystems/sandboxfs/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bazelbuild";
> +    repo = pname;
> +    rev = "sandboxfs-${version}";
> +    sha256 = "Ia6rq6FN4abnvLXjlQh4Q+8ra5JThKnC86UXC7s9//U=";
> +  };
> +
> +  cargoSha256 = "sha256-k303TjWG+n+/ZMmko84KJtYb7swuQ1ZJOc4Vq6aOhX0=";

I computed these hashes by setting these fields to the empty string and then copy-pasting the hash in the error message from nix-build. This is the format that nix-build used to print them. I'd be happy to switch to a different format if that's preferable.
