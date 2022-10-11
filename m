From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Tue, 11 Oct 2022 05:15:48 +0000
Message-ID: <194714.rc991822595@nixpkgs.nixlore.dev>
In-Reply-To: <194714@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r991822595
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/factplusplus/default.nix b/pkgs/applications/science/logic/factplusplus/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -m 755 FaCT++/obj/FaCT++ $out/bin/FaCT++
> +  '';
> +
> +   meta = with lib; {
> +    description = "Tableaux-based reasoner for expressive Description Logics (DL)";
> +    homepage    = "http://owl.cs.manchester.ac.uk/tools/fact/";
> +    maintainers = [ maintainers.mgttlinger ];
> +    license     = licenses.gpl2;

Sorry, I could have said better... `licenses.gpl2` is also deprecated (one of the reason is lack of clarity, eg whether later version is allowed or not). so better option might be `gpl2Only`, `gpl2Plus`, `lgpl2Only`, `lgpl2Plus`.
you can check its status by looking source code https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix
