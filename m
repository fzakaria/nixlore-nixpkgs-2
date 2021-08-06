From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Fri, 06 Aug 2021 08:41:20 +0000
Message-ID: <131262.rc684061617@nixpkgs.nixlore.dev>
In-Reply-To: <131262.rc683513658@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.rc683513658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r684061617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Java language server based on v3.0 of the protocol and implemented using the Java compiler API";
> +    homepage = "https://github.com/georgewfraser/java-language-server";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hqurve ];
> +    platforms = concatLists (with platforms; [ linux darwin windows ]);

platforms is mostly about hydra and normally means linux+darwin+windows. If you are on redox probably 98% of the things in nixpkgs could be broken. If the platform becomes more popular it will have more fixes, correct platforms, marked brokens.
