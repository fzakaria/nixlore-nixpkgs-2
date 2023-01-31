From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 31 Jan 2023 17:15:20 +0000
Message-ID: <175000.rc1092248874@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1092248874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Open Source, Distributed, RESTful Search Engine";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ shyim ];
> +  };

Can we get a homepage link in here? Ideally a link to their source code repository, where we can submit issues and browse the code. Should be https://github.com/opensearch-project/OpenSearch.
