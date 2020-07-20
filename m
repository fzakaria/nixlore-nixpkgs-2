From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia-designer: init at 2020.4.1
Date: Mon, 20 Jul 2020 17:53:35 +0000
Message-ID: <92093.rc457589353@nixpkgs.nixlore.dev>
In-Reply-To: <92093.rc457548260@nixpkgs.nixlore.dev>
References: <92093@nixpkgs.nixlore.dev> <92093.rc457548260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92093#discussion_r457589353
X-GitHub-Login: Pablo1107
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

Oh, I completely forgot to add myself as maintainer, will correct it.
