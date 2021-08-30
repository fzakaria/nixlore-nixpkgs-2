From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Mon, 30 Aug 2021 07:15:53 +0000
Message-ID: <124378.rc698249004@nixpkgs.nixlore.dev>
In-Reply-To: <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r698249004
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/gopkg.nix b/pkgs/servers/sql/cockroachdb/gopkg.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage    = "https://www.cockroachlabs.com";
> +    description = "A scalable, survivable, strongly-consistent SQL database";
> +    license     = licenses.bsl11;
> +    platforms   = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
> +    maintainers = with maintainers; [ rushmorem thoughtpolice ];

Feel free to add me as a maintainer.
