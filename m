From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goss: init at 0.3.16
Date: Wed, 05 May 2021 09:45:22 +0000
Message-ID: <121497.rc626423486@nixpkgs.nixlore.dev>
In-Reply-To: <121497.rc626393151@nixpkgs.nixlore.dev>
References: <121497@nixpkgs.nixlore.dev> <121497.rc626393151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121497#discussion_r626423486
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      Goss is a YAML based serverspec alternative tool for validating a server’s configuration.
> +      It eases the process of writing tests by allowing the user to generate tests from the current system state.
> +      Once the test suite is written they can be executed, waited-on, or served as a health endpoint.
> +    '';
> +    license = lib.licenses.asl20;
> +    platforms = with lib.platforms; linux;
> +    maintainers = with lib.maintainers; [ hyzual ];
> +  };

I'll add `with lib` to the `meta`. I think I'll leave platforms at linux for now, I have no way of testing if it works for darwin.
Thanks for the offer, I'll add you to the maintainer list :)
