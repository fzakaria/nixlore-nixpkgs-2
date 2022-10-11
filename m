From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Tue, 11 Oct 2022 06:46:34 +0000
Message-ID: <194714.rc991875279@nixpkgs.nixlore.dev>
In-Reply-To: <194714.rc991822595@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev> <194714.rc991822595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r991875279
X-GitHub-Login: mgttlinger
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

Thanks for clarifying. Fixed it in the latest commit.
