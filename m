From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Sun, 04 Sep 2022 10:17:06 +0000
Message-ID: <189674.rc962287640@nixpkgs.nixlore.dev>
In-Reply-To: <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev> <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#discussion_r962287640
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seqtk/default.nix b/pkgs/applications/science/biology/seqtk/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    cp $pname $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Toolkit for processing sequences in FASTA/Q formats";
> +    license = licenses.mit;
> +    homepage = "https://github.com/lh3/seqtk";
> +    platforms = platforms.x86_64;

Are you sure that this won't run on ARM and will run on everything including Linuxes and BSDs?
