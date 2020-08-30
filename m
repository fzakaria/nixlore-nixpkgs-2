From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 13:02:57 +0000
Message-ID: <95854.rc479767392@nixpkgs.nixlore.dev>
In-Reply-To: <95854.patch.a2ed3d9a2b4b@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.patch.a2ed3d9a2b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479767392
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Node.js IRC bridge for Matrix";
> +    maintainers = with maintainers; [ puffnfresh jjjollyjim ];
> +    homepage = "https://github.com/matrix-org/matrix-appservice-irc";
> +    license = licenses.asl20;
> +  };
> +
> +  passthru.tests.matrix-appservice-irc = nixosTests.matrix-appservice-irc;

Let's also add this test to the matrix-synapse package and cc @Ma27 about it.
