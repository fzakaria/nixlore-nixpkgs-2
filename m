From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build from source
Date: Wed, 02 Dec 2020 02:31:05 +0000
Message-ID: <105636.rc533854790@nixpkgs.nixlore.dev>
In-Reply-To: <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
References: <105636@nixpkgs.nixlore.dev> <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105636#discussion_r533854790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/bin.nix b/pkgs/tools/security/ghidra/bin.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
> +    homepage = "https://ghidra-sre.org/";
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ck3d govanify ];

Please add yourself as the creator to maintainers and ask other people if they want to be the maintainer before adding them.
