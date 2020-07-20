From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia-designer: init at 2020.4.1
Date: Mon, 20 Jul 2020 16:42:39 +0000
Message-ID: <92093.rc457548374@nixpkgs.nixlore.dev>
In-Reply-To: <92093.patch.506492df9cd2@nixpkgs.nixlore.dev>
References: <92093@nixpkgs.nixlore.dev> <92093.patch.506492df9cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92093#discussion_r457548374
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnia/designer.nix b/pkgs/development/web/insomnia/designer.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  preFixup = ''
> +    wrapProgram "$out/bin/designer" --prefix LD_LIBRARY_PATH : ${runtimeLibs}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://insomnia.rest/";
> +    description = "The most intuitive cross-platform REST API Client";

Please adapt, `insomnia` and `insomnia-designer` are different, right?
