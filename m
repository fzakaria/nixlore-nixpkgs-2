From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] footswitch: init at unstable-2021-03-17
Date: Fri, 13 Aug 2021 09:26:30 +0000
Message-ID: <133691.rc688375417@nixpkgs.nixlore.dev>
In-Reply-To: <133691.patch.b461164ebcf1@nixpkgs.nixlore.dev>
References: <133691@nixpkgs.nixlore.dev> <133691.patch.b461164ebcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133691#discussion_r688375417
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/footswitch/default.nix b/pkgs/tools/inputmethods/footswitch/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Command line utlities for programming PCsensor and Scythe foot switches.";
> +    homepage    = "https://github.com/rgerganov/footswitch";
> +    license     = licenses.mit;
> +    platforms   = platforms.linux;
> +    maintainers = with maintainers; [ baloo ];
> +  };

I don’t know if there is an official guideline for that, but it’s conventional to have the meta information at the end of the file (cf. [nixpkgs-hammering](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md))
