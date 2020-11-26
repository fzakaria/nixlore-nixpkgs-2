From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia-designer: init at 2020.4.1
Date: Thu, 26 Nov 2020 21:13:56 +0000
Message-ID: <92093.rc531225821@nixpkgs.nixlore.dev>
In-Reply-To: <92093.patch.506492df9cd2@nixpkgs.nixlore.dev>
References: <92093@nixpkgs.nixlore.dev> <92093.patch.506492df9cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92093#discussion_r531225821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnia/designer.nix b/pkgs/development/web/insomnia/designer.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://insomnia.rest/";
> +    description = "The most intuitive cross-platform REST API Client";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ markus1189 babariviere ];

Please add yourself as maintainer and not other people.
