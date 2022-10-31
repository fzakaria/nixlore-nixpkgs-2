From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasin-nanpa: init at 2.5.1
Date: Mon, 31 Oct 2022 22:11:18 +0000
Message-ID: <194817.rc1009916323@nixpkgs.nixlore.dev>
In-Reply-To: <194817.rc1009824691@nixpkgs.nixlore.dev>
References: <194817@nixpkgs.nixlore.dev> <194817.rc1009824691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194817#discussion_r1009916323
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nasin-nanpa/default.nix b/pkgs/data/fonts/nasin-nanpa/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/ETBCOR/${pname}";
> +    description =
> +      "UCSUR OpenType monospaced font for the Toki Pona writing system, Sitelen Pona";
> +    longDescription = ''
> +      ni li nasin pi sitelen pona.
> +      sitelen ale pi nasin ni li sama mute weka.
> +      sitelen pi nasin ni li lon nasin UCSUR kin.

It is a translation of the short description to toki pona.

Back-translating, it reads
> This is a font/style/system for writing sitelen pona.
> All the characters in this font are the same amount of space. [which is to say, they're monospaced]
> The symbols of this font are available via the [UCSUR](https://www.kreativekorp.com/ucsur/) system, too.
