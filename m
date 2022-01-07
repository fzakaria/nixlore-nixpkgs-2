From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: init at 1.1.0
Date: Fri, 07 Jan 2022 23:09:21 +0000
Message-ID: <150431.rc780578124@nixpkgs.nixlore.dev>
In-Reply-To: <150431.rc780382875@nixpkgs.nixlore.dev>
References: <150431@nixpkgs.nixlore.dev> <150431.rc780382875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150431#discussion_r780578124
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/comma/default.nix b/pkgs/tools/package-management/comma/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 , -t $out/bin
> +    ln -s $out/bin/, $out/bin/comma
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nix-community/comma";
> +    description = "Comma runs software without installing it";

Fixed
