From: "bwlang" <bwlang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Sun, 04 Sep 2022 23:53:53 +0000
Message-ID: <189674.rc962387610@nixpkgs.nixlore.dev>
In-Reply-To: <189674.rc962355098@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev> <189674.rc962355098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#discussion_r962387610
X-GitHub-Login: bwlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seqtk/default.nix b/pkgs/applications/science/biology/seqtk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Toolkit for processing sequences in FASTA/Q formats";
> +    license = licenses.mit;
> +    homepage = "https://github.com/lh3/seqtk";
> +    platforms = platforms.all;
> +    broken = stdenv.isDarwin && stdenv.isAarch64; #depends on isa-l which I could not build on darwin arch64 with clang

added the broken line to isa-l in PR #189780
