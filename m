From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moq: init at 0.2.7
Date: Mon, 15 Aug 2022 13:14:23 +0000
Message-ID: <185647.rc945717530@nixpkgs.nixlore.dev>
In-Reply-To: <185647.patch.b6dad2afe668@nixpkgs.nixlore.dev>
References: <185647@nixpkgs.nixlore.dev> <185647.patch.b6dad2afe668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185647#discussion_r945717530
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/moq/default.nix b/pkgs/development/tools/moq/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "-X main.Version=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/matryer/moq";
> +    description = "Interface mocking tool for go generate";
> +    longDescription = ''
> +      Moq is a tool that generates a struct from any interface. The struct can be used in test code as a mock of the interface.

```suggestion
      Moq is a tool that generates a struct from any interface. The struct can
      be used in test code as a mock of the interface.
```
