From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 17:12:50 +0000
Message-ID: <152626.rc776808501@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776666077@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776666077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776808501
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.cockroachlabs.com";
> +    description = "A scalable, survivable, strongly-consistent SQL database";
> +    license = licenses.bsl11;
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
> +    maintainers = with maintainers; [ rushmorem thoughtpolice turion ];

I'm going to leave myself out for the time being. I'm doing this update in order to try cockroach out on a project. If I end up using it even semi-seriously, I will add myself to the list of maintainers.
