From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freac: init 1.1.3
Date: Mon, 23 Nov 2020 17:49:29 +0000
Message-ID: <104690.rc528888982@nixpkgs.nixlore.dev>
In-Reply-To: <104690.patch.832faf8b7d14@nixpkgs.nixlore.dev>
References: <104690@nixpkgs.nixlore.dev> <104690.patch.832faf8b7d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104690#discussion_r528888982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/smooth/default.nix b/pkgs/development/libraries/smooth/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    libxml2
> +  ];
> +
> +  meta = with lib; {
> +    description = "The smooth Class Library";
> +    license = licenses.artistic2;
> +    homepage = "http://www.smooth-project.org/";
> +    maintainers = [ maintainers.shamilton ];

```suggestion
    maintainers = with maintainers; [ shamilton ];
```
