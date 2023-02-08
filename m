From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Wed, 08 Feb 2023 15:35:54 +0000
Message-ID: <213832.rc1100317082@nixpkgs.nixlore.dev>
In-Reply-To: <213832.rc1099844456@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.rc1099844456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1100317082
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rems-project/lem";
> +    description = "A tool for lightweight executable mathematics";
> +    maintainers = with maintainers; [ genericnerdyusername ];
> +    license = with licenses; [ bsd3 gpl2 ];
> +  };

I'm unable to test anything other than `x86_64-linux` without emulation, is it ok if that's the only platform I put there?
