From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Sun, 07 Mar 2021 14:50:04 +0000
Message-ID: <115261.rc589041160@nixpkgs.nixlore.dev>
In-Reply-To: <115261.rc588910507@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.rc588910507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r589041160
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://www.obdasystems.com/eddy";
> +    description = "Graphical editor for the specification and visualization of Graphol ontologies";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.koslambrou ];

Resolved
