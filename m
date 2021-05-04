From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Tue, 04 May 2021 17:11:39 +0000
Message-ID: <109561.rc625959201@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc625876348@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc625876348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r625959201
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-dendrite/default.nix b/pkgs/servers/matrix-dendrite/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "15xqd4yhsnnpz5n90fbny9i8lp7ki2z3fbpbd8cvsp49347rm483";
> +  };
> +
> +  vendorSha256 = "1l1wydvi0yalas79cvhrqg563cvs57hg9rv6qnkw879r6smb2x1n";
> +
> +  meta = with lib; {
> +    homepage = "https://matrix.org";

If so, then synapse should also be changed https://github.com/NixOS/nixpkgs/blob/1d64c0db8524b94c73e5a3d18e3c1c21c2ac0396/pkgs/servers/matrix-synapse/default.nix#L76-L78
