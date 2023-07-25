From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: init at unstable-2023-06-03
Date: Tue, 25 Jul 2023 10:54:34 +0000
Message-ID: <244979.rc1273359760@nixpkgs.nixlore.dev>
In-Reply-To: <244979.patch.87b9b9f5729d@nixpkgs.nixlore.dev>
References: <244979@nixpkgs.nixlore.dev> <244979.patch.87b9b9f5729d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244979#discussion_r1273359760
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/blisp/default.nix b/pkgs/development/embedded/blisp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "ISP tool & library for Bouffalo Labs RISC-V Microcontrollers and SoCs";
> +    license = licenses.mit;
> +    homepage = "https://github.com/pine64/blisp";
> +    maintainers = [ maintainers.fortuneteller2k ];
> +  };
> +}

```suggestion
}
# TODO: update when next stable release supports building without vendored
# libraries
```
