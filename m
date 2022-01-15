From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add yex-lang language interpreter
Date: Sat, 15 Jan 2022 08:39:49 +0000
Message-ID: <154155.rc785286595@nixpkgs.nixlore.dev>
In-Reply-To: <154155.r853528189@nixpkgs.nixlore.dev>
References: <154155@nixpkgs.nixlore.dev> <154155.r853528189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154155#discussion_r785286595
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/yex-lang/derivation.nix b/pkgs/development/interpreters/yex-lang/derivation.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +  buildInputs = [  ];
> +
> +  checkPhase = "";
> +  cargoSha256 = "sha256:0zx8h8mgaasivkmcq06c8ha4wafcfv6kgh0sb1k7g4k6q4j5ir3a";
> +
> +  meta = with lib; {
> +    description = "cool language written in rust";

```suggestion
    description = "Cool language written in rust";
```

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
