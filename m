From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] arangodb: 3.4.8 -> 3.10.0
Date: Tue, 08 Nov 2022 11:36:26 +0000
Message-ID: <194670.rc1016501338@nixpkgs.nixlore.dev>
In-Reply-To: <194670.patch.8e3643168858@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev> <194670.patch.8e3643168858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670#discussion_r1016501338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
> @@ -1,68 +1,81 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.arangodb.com";
> +    description = "A native multi-model database with flexible data models for documents, graphs, and key-values";
> +    license = licenses.asl20;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = [ maintainers.flosse maintainers.jsoo1 ];

```suggestion
    maintainers = with maintainers; [ flosse jsoo1 ];
```
