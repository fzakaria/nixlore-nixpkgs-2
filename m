From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrs: init at 0.8.6
Date: Mon, 11 Jan 2021 22:50:15 +0000
Message-ID: <108945.rc555390234@nixpkgs.nixlore.dev>
In-Reply-To: <108945.rc554783730@nixpkgs.nixlore.dev>
References: <108945@nixpkgs.nixlore.dev> <108945.rc554783730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108945#discussion_r555390234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/electrs.nix b/pkgs/applications/blockchains/electrs.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  cargoSha256 = "11xwjcfc3kqjyp94qzmyb26xwynf4f1q3ac3rp7l7qq1njly07gr";
> +
> +  meta = with lib; {
> +    description = "An efficient re-implementation of Electrum Server in Rust";
> +    homepage = "https://github.com/romanz/electrs";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ prusnak ];

If platforms is set to platforms.unix than it is not required for buildRustPackage, buildGoModule or buildPythonPackage because they all default to it.
