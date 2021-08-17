From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gay: init at 1.2.8
Date: Tue, 17 Aug 2021 02:57:18 +0000
Message-ID: <134375.rc689997339@nixpkgs.nixlore.dev>
In-Reply-To: <134375.patch.2fb830b80147@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev> <134375.patch.2fb830b80147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375#discussion_r689997339
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/ms-jpq/gay";
> +    description = "Colour your text / terminal to be more gay.";
> +    longDescription = ''
> +      Colour your text / terminal to be more gay.
> +      Gayer version of lolcat.
> +    '';
> +    license = licenses.publicDomain;

[Maybe `licenses.mit`](https://github.com/ms-jpq/gay/blob/%3C3/LICENSE)? I am not sure.
